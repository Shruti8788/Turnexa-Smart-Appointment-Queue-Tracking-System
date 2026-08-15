package com.smartqueue.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.smartqueue.model.Service;
import com.smartqueue.util.DBConnection;

public class ServiceDAO {

    public List<Service> getAllServices() {

        List<Service> services =
                new ArrayList<>();

        String sql =
                "SELECT * FROM services " +
                "WHERE status='ACTIVE'";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
        ) {

            while (rs.next()) {

                Service service = new Service();

                service.setServiceId(
                        rs.getInt("service_id"));

                service.setServiceName(
                        rs.getString("service_name"));

                service.setDescription(
                        rs.getString("description"));

                service.setAverageTime(
                        rs.getInt("average_time"));

                service.setStatus(
                        rs.getString("status"));

                services.add(service);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return services;
    }
}