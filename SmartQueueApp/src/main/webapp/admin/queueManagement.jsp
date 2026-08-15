<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>

<%@ page import="com.smartqueue.util.DBConnection" %>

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

String sql =
        "SELECT qt.token_id, " +
        "qt.token_number, " +
        "qt.status, " +
        "u.full_name, " +
        "s.service_name " +

        "FROM queue_tokens qt " +

        "JOIN appointments a " +
        "ON qt.appointment_id=a.appointment_id " +

        "JOIN users u " +
        "ON a.user_id=u.user_id " +

        "JOIN services s " +
        "ON a.service_id=s.service_id " +

        "WHERE qt.queue_date=CURDATE() " +

        "ORDER BY qt.token_id";

Connection con =
        DBConnection.getConnection();

PreparedStatement ps =
        con.prepareStatement(sql);

ResultSet rs =
        ps.executeQuery();
%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta http-equiv="refresh"
          content="10">

    <title>Queue Management</title>

    <link rel="stylesheet"
          href="../css/style.css">

</head>

<body>

<header>

    <h2>🎫 Queue Management</h2>

    <a href="adminDashboard.jsp">
        Dashboard
    </a>

</header>


<div class="dashboard">

    <h1>Today's Queue</h1>

    <form action="../NextTokenServlet"
          method="post">

        <button type="submit">
            📢 Call Next Token
        </button>

    </form>


    <table>

        <tr>

            <th>Token</th>
            <th>Customer</th>
            <th>Service</th>
            <th>Status</th>
            <th>Action</th>

        </tr>


        <%
        while (rs.next()) {
        %>

        <tr>

            <td>
                <%= rs.getString("token_number") %>
            </td>

            <td>
                <%= rs.getString("full_name") %>
            </td>

            <td>
                <%= rs.getString("service_name") %>
            </td>

            <td>
                <%= rs.getString("status") %>
            </td>

            <td>

                <%
                if ("CALLED".equals(
                        rs.getString("status"))) {
                %>

                    <form
                        action="../CompleteTokenServlet"
                        method="post">

                        <input type="hidden"
                               name="tokenId"
                               value="<%= rs.getInt("token_id") %>">

                        <button type="submit">
                            Complete
                        </button>

                    </form>

                <%
                }
                %>

            </td>

        </tr>

        <%
        }
        %>

    </table>

</div>

</body>

</html>

<%
rs.close();
ps.close();
con.close();
%>