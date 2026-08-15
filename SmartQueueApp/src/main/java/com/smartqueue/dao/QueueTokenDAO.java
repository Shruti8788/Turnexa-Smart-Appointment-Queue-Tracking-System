
package com.smartqueue.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.smartqueue.model.QueueStatus;
import com.smartqueue.util.DBConnection;

public class QueueTokenDAO {


    // =========================================================
    // CREATE TOKEN
    // =========================================================

    public String createToken(int appointmentId) {

        String countSQL =
                "SELECT COUNT(*) FROM queue_tokens " +
                "WHERE queue_date=CURDATE()";

        String insertSQL =
                "INSERT INTO queue_tokens " +
                "(appointment_id,token_number,queue_date,status) " +
                "VALUES (?, ?, CURDATE(), 'WAITING')";

        try (
            Connection con = DBConnection.getConnection()
        ) {

            int count = 0;

            try (
                PreparedStatement ps =
                        con.prepareStatement(countSQL);

                ResultSet rs =
                        ps.executeQuery()
            ) {

                if (rs.next()) {
                    count = rs.getInt(1);
                }
            }


            String tokenNumber =
                    "T" + String.format(
                            "%03d",
                            count + 1
                    );


            try (
                PreparedStatement ps =
                        con.prepareStatement(insertSQL)
            ) {

                ps.setInt(1, appointmentId);
                ps.setString(2, tokenNumber);

                ps.executeUpdate();
            }


            return tokenNumber;


        } catch (Exception e) {

            e.printStackTrace();
        }


        return null;
    }



    // =========================================================
    // GET QUEUE STATUS FOR LOGGED-IN USER
    // =========================================================

    public QueueStatus getQueueStatus(int userId) {

        String sql =
                "SELECT qt.token_number, " +
                "s.service_name, qt.status, " +
                "s.average_time, " +

                "(SELECT COUNT(*) " +
                "FROM queue_tokens q2 " +
                "JOIN appointments a2 " +
                "ON q2.appointment_id=a2.appointment_id " +
                "WHERE q2.queue_date=CURDATE() " +
                "AND q2.status='WAITING' " +
                "AND q2.token_id < qt.token_id) " +
                "AS people_ahead " +

                "FROM queue_tokens qt " +

                "JOIN appointments a " +
                "ON qt.appointment_id=a.appointment_id " +

                "JOIN services s " +
                "ON a.service_id=s.service_id " +

                "WHERE a.user_id=? " +
                "AND qt.queue_date=CURDATE() " +
                "AND qt.status IN ('WAITING','CALLED') " +

                "ORDER BY qt.token_id DESC " +
                "LIMIT 1";


        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setInt(1, userId);


            ResultSet rs =
                    ps.executeQuery();


            if (rs.next()) {

                QueueStatus status =
                        new QueueStatus();


                status.setTokenNumber(
                        rs.getString("token_number")
                );


                status.setServiceName(
                        rs.getString("service_name")
                );


                status.setStatus(
                        rs.getString("status")
                );


                int peopleAhead =
                        rs.getInt("people_ahead");


                int averageTime =
                        rs.getInt("average_time");


                status.setPeopleAhead(
                        peopleAhead
                );


                status.setEstimatedWait(
                        peopleAhead * averageTime
                );


                return status;
            }


        } catch (Exception e) {

            e.printStackTrace();
        }


        return null;
    }



    // =========================================================
    // CALL NEXT TOKEN
    // =========================================================

    public boolean callNextToken() {

        String sql =
                "UPDATE queue_tokens " +
                "SET status='CALLED', called_at=NOW() " +
                "WHERE token_id=(" +
                "SELECT token_id FROM (" +
                "SELECT token_id " +
                "FROM queue_tokens " +
                "WHERE queue_date=CURDATE() " +
                "AND status='WAITING' " +
                "ORDER BY token_id " +
                "LIMIT 1" +
                ") AS temp)";


        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            return ps.executeUpdate() > 0;


        } catch (Exception e) {

            e.printStackTrace();
        }


        return false;
    }



    // =========================================================
    // COMPLETE TOKEN
    // =========================================================

    public boolean completeToken(int tokenId) {

        String sql =
                "UPDATE queue_tokens " +
                "SET status='COMPLETED', " +
                "completed_at=NOW() " +
                "WHERE token_id=?";


        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setInt(1, tokenId);


            return ps.executeUpdate() > 0;


        } catch (Exception e) {

            e.printStackTrace();
        }


        return false;
    }



    // =========================================================
    // LIVE QUEUE STATUS
    // =========================================================

    public QueueStatus getLiveQueueStatus(
            String tokenNumber) {

        QueueStatus status = null;


        String sql =
                "SELECT qt.token_number, " +
                "s.service_name, " +
                "qt.status, " +
                "s.average_time, " +

                "(SELECT COUNT(*) " +
                "FROM queue_tokens q2 " +
                "WHERE q2.queue_date=CURDATE() " +
                "AND q2.status='WAITING' " +
                "AND q2.token_id < qt.token_id) " +
                "AS people_ahead " +

                "FROM queue_tokens qt " +

                "JOIN appointments a " +
                "ON qt.appointment_id=a.appointment_id " +

                "JOIN services s " +
                "ON a.service_id=s.service_id " +

                "WHERE qt.token_number=? " +
                "AND qt.queue_date=CURDATE() " +

                "LIMIT 1";


        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setString(1, tokenNumber);


            ResultSet rs =
                    ps.executeQuery();


            if (rs.next()) {

                status =
                        new QueueStatus();


                status.setTokenNumber(
                        rs.getString("token_number")
                );


                status.setServiceName(
                        rs.getString("service_name")
                );


                status.setStatus(
                        rs.getString("status")
                );


                int peopleAhead =
                        rs.getInt("people_ahead");


                int averageTime =
                        rs.getInt("average_time");


                status.setPeopleAhead(
                        peopleAhead
                );


                status.setEstimatedWait(
                        peopleAhead * averageTime
                );
            }


        } catch (Exception e) {

            e.printStackTrace();
        }


        return status;
    }



    // =========================================================
    // GET PEOPLE AHEAD
    // =========================================================

    public int getPeopleAhead(
            String tokenNumber) {

        int count = 0;


        String sql =
                "SELECT COUNT(*) " +
                "FROM queue_tokens q1 " +
                "JOIN queue_tokens q2 " +
                "ON q1.queue_date=q2.queue_date " +

                "WHERE q1.token_number=? " +
                "AND q1.queue_date=CURDATE() " +

                "AND q2.queue_date=CURDATE() " +
                "AND q2.status='WAITING' " +

                "AND q2.token_id < q1.token_id";


        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setString(1, tokenNumber);


            ResultSet rs =
                    ps.executeQuery();


            if (rs.next()) {

                count =
                        rs.getInt(1);
            }


        } catch (Exception e) {

            e.printStackTrace();
        }


        return count;
    }



    // =========================================================
    // GET AVERAGE SERVICE TIME
    // =========================================================

    public int getAverageServiceTime() {

        int averageTime = 10;


        String sql =
                "SELECT AVG(s.average_time) " +
                "FROM queue_tokens qt " +

                "JOIN appointments a " +
                "ON qt.appointment_id=a.appointment_id " +

                "JOIN services s " +
                "ON a.service_id=s.service_id " +

                "WHERE qt.queue_date=CURDATE() " +
                "AND qt.status IN " +
                "('WAITING','CALLED','COMPLETED')";


        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ResultSet rs =
                    ps.executeQuery();


            if (rs.next()) {

                int value =
                        rs.getInt(1);


                if (value > 0) {

                    averageTime =
                            value;
                }
            }


        } catch (Exception e) {

            e.printStackTrace();
        }


        return averageTime;
    }

}

