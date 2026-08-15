<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.smartqueue.model.User" %>

<%
User user =
        (User) session.getAttribute("user");

if (user == null ||
    !"ADMIN".equals(user.getRole())) {

    response.sendRedirect(
            "../login.jsp"
    );

    return;
}
%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>Admin Dashboard</title>

    <link rel="stylesheet"
          href="../css/style.css">

</head>

<body>

<header>

    <h2>🎫 SmartQueue Admin</h2>

    <a href="../LogoutServlet">
        Logout
    </a>

</header>


<div class="dashboard">

    <h1>Welcome Admin</h1>

    <div class="cards">

        <div class="card">

            <h2>🎫 Queue Management</h2>

            <p>
                Manage today's queue.
            </p>

            <a class="btn"
               href="queueManagement.jsp">

                Manage Queue

            </a>

        </div>

    </div>

</div>

</body>

</html>