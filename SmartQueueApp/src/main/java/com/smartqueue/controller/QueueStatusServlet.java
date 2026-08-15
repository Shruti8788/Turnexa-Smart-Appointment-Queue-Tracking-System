package com.smartqueue.controller;

import java.io.IOException;

import com.smartqueue.dao.QueueTokenDAO;
import com.smartqueue.model.QueueStatus;
import com.smartqueue.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/QueueStatusServlet")
public class QueueStatusServlet extends HttpServlet {

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        if (session == null) {

            response.sendRedirect(
                    "login.jsp"
            );

            return;
        }

        User user =
                (User) session.getAttribute("user");

        if (user == null) {

            response.sendRedirect(
                    "login.jsp"
            );

            return;
        }

        QueueTokenDAO dao =
                new QueueTokenDAO();

        QueueStatus status =
                dao.getQueueStatus(
                        user.getUserId()
                );

        request.setAttribute(
                "queueStatus",
                status
        );

        request.getRequestDispatcher(
                "queueStatus.jsp"
        ).forward(
                request,
                response
        );
    }
}