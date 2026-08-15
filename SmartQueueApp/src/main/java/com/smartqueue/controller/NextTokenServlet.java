package com.smartqueue.controller;

import java.io.IOException;

import com.smartqueue.dao.QueueTokenDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/NextTokenServlet")
public class NextTokenServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        QueueTokenDAO dao =
                new QueueTokenDAO();

        dao.callNextToken();

        response.sendRedirect(
                "admin/queueManagement.jsp"
        );
    }
}