<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>Login</title>

    <link rel="stylesheet"
          href="css/style.css">

</head>

<body>

<div class="form-container">

    <h2>SmartQueue Login</h2>

    <%
        String error =
                request.getParameter("error");

        String message =
                request.getParameter("message");

        if (error != null) {
    %>

        <div class="error">
            <%= error %>
        </div>

    <%
        }

        if (message != null) {
    %>

        <div class="success">
            <%= message %>
        </div>

    <%
        }
    %>

    <form action="LoginServlet"
          method="post">

        <label>Email</label>

        <input type="email"
               name="email"
               required>


        <label>Password</label>

        <input type="password"
               name="password"
               required>


        <button type="submit">
            Login
        </button>

    </form>

    <p>
        Don't have an account?

        <a href="signup.jsp">
            Signup
        </a>
    </p>

</div>

</body>

</html>