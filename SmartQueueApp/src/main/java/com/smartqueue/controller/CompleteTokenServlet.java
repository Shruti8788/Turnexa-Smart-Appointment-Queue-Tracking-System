package com.smartqueue.controller;

import java.io.IOException;

import com.smartqueue.dao.QueueTokenDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/CompleteTokenServlet")
public class CompleteTokenServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int tokenId =
                Integer.parseInt(
                        request.getParameter("tokenId")
                );

        QueueTokenDAO dao =
                new QueueTokenDAO();

        dao.completeToken(tokenId);

        response.sendRedirect(
                "admin/queueManagement.jsp"
        );
    }
}