package com.smartqueue.controller;

import java.io.IOException;
import java.io.PrintWriter;

import com.smartqueue.dao.QueueTokenDAO;
import com.smartqueue.model.QueueStatus;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/QueueLiveStatusServlet")
public class QueueLiveStatusServlet extends HttpServlet {

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        PrintWriter out = response.getWriter();

        try {

            String tokenNumber =
                    request.getParameter("tokenNumber");

            if (tokenNumber == null ||
                tokenNumber.trim().isEmpty()) {

                out.print(
                    "{\"success\":false,\"message\":\"Token not found\"}"
                );

                return;
            }

            QueueTokenDAO dao =
                    new QueueTokenDAO();

            QueueStatus status =
                    dao.getLiveQueueStatus(tokenNumber);

            if (status == null) {

                out.print(
                    "{\"success\":false,\"message\":\"Queue information not found\"}"
                );

                return;
            }

            String json =
                    "{"
                    + "\"success\":true,"
                    + "\"tokenNumber\":\""
                    + status.getTokenNumber()
                    + "\","
                    + "\"serviceName\":\""
                    + status.getServiceName()
                    + "\","
                    + "\"status\":\""
                    + status.getStatus()
                    + "\","
                    + "\"peopleAhead\":"
                    + status.getPeopleAhead()
                    + ","
                    + "\"estimatedWait\":"
                    + status.getEstimatedWait()
                    + "}";

            out.print(json);

        } catch (Exception e) {

            e.printStackTrace();

            out.print(
                "{\"success\":false,\"message\":\"Server error\"}"
            );
        }
    }
}