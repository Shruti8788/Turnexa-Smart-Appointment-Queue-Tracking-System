<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>Signup</title>

    <link rel="stylesheet"
          href="css/style.css">

</head>

<body>

<div class="form-container">

    <h2>Create Account</h2>

    <%
        String error =
                request.getParameter("error");

        if (error != null) {
    %>

        <div class="error">
            <%= error %>
        </div>

    <%
        }
    %>

    <form action="SignupServlet"
          method="post">

        <label>Full Name</label>

        <input type="text"
               name="fullName"
               required>


        <label>Email</label>

        <input type="email"
               name="email"
               required>


        <label>Phone</label>

        <input type="text"
               name="phone"
               required>


        <label>Password</label>

        <input type="password"
               name="password"
               required>


        <button type="submit">
            Signup
        </button>

    </form>

    <p>
        Already have an account?

        <a href="login.jsp">
            Login
        </a>
    </p>

</div>

</body>

</html>