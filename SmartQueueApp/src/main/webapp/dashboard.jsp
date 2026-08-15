<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="com.smartqueue.model.User" %>
<%@ page import="com.smartqueue.model.QueueStatus" %>
<%@ page import="com.smartqueue.dao.QueueTokenDAO" %>

<%
User user =
(User) session.getAttribute("user");

if (user == null) {

    response.sendRedirect("login.jsp");
    return;
}


/*
 * Get current queue information
 */
QueueTokenDAO queueDAO =
        new QueueTokenDAO();

QueueStatus queueStatus =
        queueDAO.getQueueStatus(
                user.getUserId()
        );
%>


<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>SmartQueue Dashboard</title>

<link rel="stylesheet"
      href="css/style.css">


<style>

/* =====================================================
   GENERAL
   ===================================================== */

* {
    box-sizing: border-box;
}

body {

    margin: 0;

    font-family:
        Arial,
        Helvetica,
        sans-serif;

    background: #f4f7fb;

    color: #111827;
}


/* =====================================================
   NAVBAR
   ===================================================== */

.navbar {

    height: 82px;

    background: #243f91;

    color: white;

    display: flex;

    align-items: center;

    justify-content: space-between;

    padding: 0 50px;

}


.logo {

    font-size: 28px;

    font-weight: bold;

}


.logo-icon {

    color: #ffd43b;

}


.logout {

    color: white;

    text-decoration: none;

    font-size: 16px;

    padding: 10px 18px;

    border-radius: 8px;

}


.logout:hover {

    background: rgba(255,255,255,0.15);

}


/* =====================================================
   MAIN CONTAINER
   ===================================================== */

.container {

    max-width: 1250px;

    margin: 0 auto;

    padding: 45px 25px;

}


/* =====================================================
   WELCOME
   ===================================================== */

.welcome {

    margin-bottom: 30px;

}


.welcome h1 {

    margin: 0;

    font-size: 36px;

    color: #111827;

}


.welcome p {

    margin-top: 10px;

    color: #64748b;

    font-size: 17px;

}


/* =====================================================
   MAIN GRID
   ===================================================== */

.dashboard-grid {

    display: grid;

    grid-template-columns:
        2fr 1fr;

    gap: 25px;

}


/* =====================================================
   LIVE QUEUE CARD
   ===================================================== */

.live-card {

    background: white;

    border-radius: 18px;

    padding: 30px;

    box-shadow:
        0 8px 25px
        rgba(0,0,0,0.08);

}


.live-header {

    display: flex;

    justify-content: space-between;

    align-items: center;

}


.live-header h2 {

    margin: 0;

    font-size: 23px;

}


.status-badge {

    padding: 7px 13px;

    border-radius: 20px;

    font-size: 13px;

    font-weight: bold;

    background: #dcfce7;

    color: #166534;

}


.token-section {

    text-align: center;

    padding: 25px 0;

}


.token-label {

    color: #64748b;

    font-size: 14px;

}


.token-number {

    font-size: 55px;

    font-weight: bold;

    color: #2563eb;

    margin: 10px 0;

}


/* =====================================================
   QUEUE STATS
   ===================================================== */

.queue-stats {

    display: grid;

    grid-template-columns:
        repeat(3, 1fr);

    gap: 15px;

}


.stat {

    background: #f8fafc;

    padding: 18px;

    border-radius: 12px;

    text-align: center;

}


.stat-icon {

    font-size: 25px;

}


.stat-value {

    display: block;

    font-size: 23px;

    font-weight: bold;

    margin-top: 5px;

}


.stat-label {

    display: block;

    color: #64748b;

    font-size: 13px;

    margin-top: 4px;

}


/* =====================================================
   SMART ALERT
   ===================================================== */

.smart-alert {

    margin-top: 20px;

    padding: 17px;

    border-radius: 12px;

    background: #eff6ff;

    color: #1e40af;

    text-align: center;

    font-size: 15px;

}


.near-alert {

    background: #fef3c7;

    color: #92400e;

}


.turn-alert {

    background: #fee2e2;

    color: #991b1b;

}


/* =====================================================
   BUTTON
   ===================================================== */

.btn {

    display: inline-block;

    background: #2563eb;

    color: white;

    text-decoration: none;

    padding: 12px 20px;

    border-radius: 9px;

    font-weight: 600;

    margin-top: 18px;

}


.btn:hover {

    background: #1d4ed8;

}


/* =====================================================
   APPOINTMENT CARD
   ===================================================== */

.appointment-card {

    background: white;

    border-radius: 18px;

    padding: 30px;

    box-shadow:
        0 8px 25px
        rgba(0,0,0,0.08);

}


.appointment-card h2 {

    margin-top: 0;

}


.appointment-icon {

    font-size: 50px;

    margin: 15px 0;

}


.appointment-card p {

    color: #64748b;

    line-height: 1.6;

}


/* =====================================================
   QUICK ACTIONS
   ===================================================== */

.section-title {

    margin-top: 35px;

    margin-bottom: 18px;

    font-size: 23px;

}


.quick-actions {

    display: grid;

    grid-template-columns:
        repeat(3, 1fr);

    gap: 20px;

}


.action-card {

    background: white;

    padding: 25px;

    border-radius: 15px;

    text-decoration: none;

    color: #111827;

    box-shadow:
        0 5px 18px
        rgba(0,0,0,0.06);

    transition:
        transform 0.2s,
        box-shadow 0.2s;

}


.action-card:hover {

    transform: translateY(-4px);

    box-shadow:
        0 10px 25px
        rgba(0,0,0,0.10);

}


.action-icon {

    font-size: 32px;

}


.action-card h3 {

    margin-bottom: 8px;

}


.action-card p {

    color: #64748b;

    margin: 0;

}


/* =====================================================
   NO QUEUE
   ===================================================== */

.no-queue {

    text-align: center;

    padding: 25px;

}


.no-queue-icon {

    font-size: 55px;

}


/* =====================================================
   LIVE INDICATOR
   ===================================================== */

.live-indicator {

    display: inline-flex;

    align-items: center;

    gap: 6px;

    color: #16a34a;

    font-size: 13px;

}


.live-dot {

    width: 8px;

    height: 8px;

    background: #22c55e;

    border-radius: 50%;

}


/* =====================================================
   RESPONSIVE
   ===================================================== */

@media(max-width: 850px) {

    .dashboard-grid {

        grid-template-columns: 1fr;

    }


    .queue-stats {

        grid-template-columns: 1fr;

    }


    .quick-actions {

        grid-template-columns: 1fr;

    }


    .navbar {

        padding: 0 20px;

    }


    .welcome h1 {

        font-size: 28px;

    }

}

</style>

</head>


<body>


<!-- =====================================================
     NAVBAR
     ===================================================== -->

<div class="navbar">

    <div class="logo">

        <span class="logo-icon">🎫</span>

        SmartQueue

    </div>


    <div>

        <a class="logout"
           href="LogoutServlet">

            Logout

        </a>

    </div>

</div>



<!-- =====================================================
     MAIN
     ===================================================== -->

<div class="container">


    <!-- WELCOME -->

    <div class="welcome">

        <h1>

            Welcome,
            <%= user.getFullName() %>! 👋

        </h1>


        <p>

            Manage your appointments
            and monitor your queue in real time.

        </p>

    </div>



    <!-- =================================================
         MAIN DASHBOARD GRID
         ================================================= -->

    <div class="dashboard-grid">


        <!-- =================================================
             LIVE QUEUE
             ================================================= -->

        <div class="live-card">


            <div class="live-header">

                <h2>

                    🎫 Your Live Queue

                </h2>


                <span class="live-indicator">

                    <span class="live-dot"></span>

                    LIVE

                </span>

            </div>


<%
if (queueStatus == null) {
%>


            <!-- NO ACTIVE QUEUE -->

            <div class="no-queue">

                <div class="no-queue-icon">

                    🎫

                </div>


                <h2>

                    No Active Queue

                </h2>


                <p>

                    You don't have an
                    active queue token right now.

                </p>


                <a class="btn"
                   href="bookAppointment.jsp">

                    📅 Book Appointment

                </a>

            </div>


<%
} else {
%>


            <!-- TOKEN -->

            <div class="token-section">

                <span class="token-label">

                    YOUR TOKEN

                </span>


                <div class="token-number"
                     id="dashboardToken">

                    <%= queueStatus.getTokenNumber() %>

                </div>


                <span
                    class="status-badge"
                    id="dashboardStatus">

                    🟢
                    <%= queueStatus.getStatus() %>

                </span>

            </div>



            <!-- QUEUE STATS -->

            <div class="queue-stats">


                <div class="stat">

                    <div class="stat-icon">
                        👥
                    </div>

                    <span
                        class="stat-value"
                        id="dashboardPeople">

                        <%= queueStatus.getPeopleAhead() %>

                    </span>

                    <span class="stat-label">

                        People Ahead

                    </span>

                </div>



                <div class="stat">

                    <div class="stat-icon">
                        ⏱️
                    </div>

                    <span
                        class="stat-value"
                        id="dashboardWait">

                        <%= queueStatus.getEstimatedWait() %>
                        min

                    </span>

                    <span class="stat-label">

                        Estimated Wait

                    </span>

                </div>



                <div class="stat">

                    <div class="stat-icon">
                        🟢
                    </div>

                    <span
                        class="stat-value"
                        id="queueHealth">

                        NORMAL

                    </span>

                    <span class="stat-label">

                        Queue Health

                    </span>

                </div>

            </div>



            <!-- SMART ALERT -->

            <div
                id="smartAlert"
                class="smart-alert">

                🟢 Queue is moving normally.

            </div>



            <!-- VIEW QUEUE -->

            <a class="btn"
               href="QueueStatusServlet">

                🎫 View Full Queue

            </a>


<%
}
%>

        </div>



        <!-- =================================================
             APPOINTMENT CARD
             ================================================= -->

        <div class="appointment-card">

            <h2>

                📅 Appointments

            </h2>


            <div class="appointment-icon">

                🗓️

            </div>


            <h3>

                Book Your Next Visit

            </h3>


            <p>

                Select a service and reserve
                your place in the queue.

            </p>


            <a class="btn"
               href="bookAppointment.jsp">

                📅 Book Appointment

            </a>

        </div>

    </div>



    <!-- =================================================
         QUICK ACTIONS
         ================================================= -->

    <h2 class="section-title">

        ⚡ Quick Actions

    </h2>


    <div class="quick-actions">


        <a class="action-card"
           href="bookAppointment.jsp">

            <div class="action-icon">

                📅

            </div>

            <h3>

                Book Appointment

            </h3>

            <p>

                Choose a service and
                get your queue token.

            </p>

        </a>



        <a class="action-card"
           href="QueueStatusServlet">

            <div class="action-icon">

                🎫

            </div>

            <h3>

                Live Queue

            </h3>

            <p>

                Monitor your token,
                position and waiting time.

            </p>

        </a>



        <a class="action-card"
           href="LogoutServlet">

            <div class="action-icon">

                👤

            </div>

            <h3>

                Account

            </h3>

            <p>

                Securely logout from
                your SmartQueue account.

            </p>

        </a>

    </div>

</div>



<%
if (queueStatus != null) {
%>


<!-- =====================================================
     LIVE DASHBOARD JAVASCRIPT
     ===================================================== -->

<script>


const dashboardToken =
    "<%= queueStatus.getTokenNumber() %>";



/*
 * Check live queue status
 */
function updateDashboardQueue() {


    fetch(
        "QueueLiveStatusServlet?tokenNumber="
        +
        encodeURIComponent(
            dashboardToken
        )
    )


    .then(function(response) {

        return response.json();

    })


    .then(function(data) {


        if (!data.success) {

            return;

        }


        /*
         * Update token
         */
        document.getElementById(
            "dashboardToken"
        ).innerText =
            data.tokenNumber;



        /*
         * Update status
         */
        const statusElement =
            document.getElementById(
                "dashboardStatus"
            );


        statusElement.innerText =
            data.status;


        /*
         * Update people ahead
         */
        document.getElementById(
            "dashboardPeople"
        ).innerText =
            data.peopleAhead;



        /*
         * Update estimated wait
         */
        document.getElementById(
            "dashboardWait"
        ).innerText =
            data.estimatedWait
            + " min";



        /*
         * Queue health
         */
        const health =
            document.getElementById(
                "queueHealth"
            );


        if (data.peopleAhead <= 5) {

            health.innerText =
                "NORMAL";

        }

        else if (data.peopleAhead <= 10) {

            health.innerText =
                "BUSY";

        }

        else {

            health.innerText =
                "HIGH";

        }



        /*
         * Smart notification
         */
        const alert =
            document.getElementById(
                "smartAlert"
            );


        if (
            data.status === "CALLED" ||
            data.status === "SERVING"
        ) {


            alert.className =
                "smart-alert turn-alert";


            alert.innerHTML =
                "🚨 <strong>YOUR TURN!</strong><br>" +
                "Please proceed to the service counter.";

        }


        else if (data.peopleAhead <= 2) {


            alert.className =
                "smart-alert near-alert";


            alert.innerHTML =
                "🔔 <strong>Your turn is near!</strong><br>" +
                "Only "
                +
                data.peopleAhead
                +
                " people are ahead of you.";

        }


        else {


            alert.className =
                "smart-alert";


            alert.innerHTML =
                "🟢 <strong>Queue is moving normally.</strong><br>" +
                data.peopleAhead
                +
                " people are ahead of you.";

        }

    })


    .catch(function(error) {

        console.log(
            "Dashboard live update error:",
            error
        );

    });

}



/*
 * Update every 5 seconds
 */
setInterval(
    updateDashboardQueue,
    5000
);


/*
 * Initial update
 */
updateDashboardQueue();


</script>


<%
}
%>


</body>

</html>