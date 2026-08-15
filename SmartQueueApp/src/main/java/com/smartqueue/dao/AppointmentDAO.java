package com.smartqueue.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Time;

import com.smartqueue.util.DBConnection;

public class AppointmentDAO {

    public int createAppointment(
            int userId,
            int serviceId,
            Date date,
            Time time) {

        String sql =
                "INSERT INTO appointments " +
                "(user_id,service_id,appointment_date," +
                "appointment_time,status) " +
                "VALUES (?,?,?,?,?)";

        try (
            Connection con = DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(
                            sql,
                            PreparedStatement.RETURN_GENERATED_KEYS
                    )
        ) {

            ps.setInt(1, userId);
            ps.setInt(2, serviceId);
            ps.setDate(3, date);
            ps.setTime(4, time);
            ps.setString(5, "BOOKED");

            int result = ps.executeUpdate();

            if (result > 0) {

                ResultSet rs =
                        ps.getGeneratedKeys();

                if (rs.next()) {
                    return rs.getInt(1);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return -1;
    }
}