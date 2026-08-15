<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>

<%@ page import="com.smartqueue.model.Service" %>

<%@ page import="com.smartqueue.model.User" %>

<%@ page import="com.smartqueue.dao.ServiceDAO" %>

<%
User user =
        (User) session.getAttribute("user");

if (user == null) {

    response.sendRedirect(
            "login.jsp"
    );

    return;
}

ServiceDAO serviceDAO =
        new ServiceDAO();

List<Service> services =
        serviceDAO.getAllServices();
%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>Book Appointment</title>

    <link rel="stylesheet"
          href="css/style.css">

</head>

<body>

<div class="form-container">

    <h2>Book Appointment</h2>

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


    <form action="BookAppointmentServlet"
          method="post">

        <label>Select Service</label>

        <select name="serviceId"
                required>

            <option value="">
                -- Select Service --
            </option>

            <%
            for (Service service : services) {
            %>

                <option
                    value="<%= service.getServiceId() %>">

                    <%= service.getServiceName() %>
                    -
                    <%= service.getAverageTime() %>
                    minutes

                </option>

            <%
            }
            %>

        </select>


        <label>Appointment Date</label>

        <input type="date"
               name="appointmentDate"
               required>


        <label>Appointment Time</label>

        <input type="time"
               name="appointmentTime"
               required>


        <button type="submit">
            Book Appointment
        </button>

    </form>

</div>

</body>

</html>