package com.smartqueue.controller;

import java.io.IOException;

import com.smartqueue.dao.UserDAO;
import com.smartqueue.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/SignupServlet")
public class SignupServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String fullName =
                request.getParameter("fullName");

        String email =
                request.getParameter("email");

        String phone =
                request.getParameter("phone");

        String password =
                request.getParameter("password");

        User user =
                new User(
                        fullName,
                        email,
                        phone,
                        password
                );

        UserDAO dao =
                new UserDAO();

        boolean result =
                dao.registerUser(user);

        if (result) {

            response.sendRedirect(
                    "login.jsp?message=Registration Successful"
            );

        } else {

            response.sendRedirect(
                    "signup.jsp?error=Registration Failed"
            );
        }
    }
}