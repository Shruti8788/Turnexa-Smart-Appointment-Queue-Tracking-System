package com.smartqueue.controller;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;

import com.smartqueue.dao.AppointmentDAO;
import com.smartqueue.dao.QueueTokenDAO;
import com.smartqueue.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/BookAppointmentServlet")
public class BookAppointmentServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession();

        User user =
                (User) session.getAttribute("user");

        if (user == null) {

            response.sendRedirect(
                    "login.jsp"
            );

            return;
        }

        int serviceId =
                Integer.parseInt(
                        request.getParameter("serviceId")
                );

        Date date =
                Date.valueOf(
                        request.getParameter(
                                "appointmentDate"
                        )
                );

        Time time =
                Time.valueOf(
                        request.getParameter(
                                "appointmentTime"
                        ) + ":00"
                );

        AppointmentDAO appointmentDAO =
                new AppointmentDAO();

        int appointmentId =
                appointmentDAO.createAppointment(
                        user.getUserId(),
                        serviceId,
                        date,
                        time
                );

        if (appointmentId > 0) {

            QueueTokenDAO queueDAO =
                    new QueueTokenDAO();

            String token =
                    queueDAO.createToken(
                            appointmentId
                    );

            if (token != null) {

                response.sendRedirect(
                        "QueueStatusServlet"
                );

            } else {

                response.sendRedirect(
                        "bookAppointment.jsp?error=Token creation failed"
                );
            }

        } else {

            response.sendRedirect(
                    "bookAppointment.jsp?error=Booking failed"
            );
        }
    }
}