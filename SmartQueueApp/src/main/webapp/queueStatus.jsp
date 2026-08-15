<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="com.smartqueue.model.User" %>
<%@ page import="com.smartqueue.model.QueueStatus" %>

<%
User user = (User) session.getAttribute("user");

if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}

QueueStatus status =
        (QueueStatus) request.getAttribute("queueStatus");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Live Queue Status - SmartQueue</title>

<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f3f6fb;
    color: #172033;
}

.navbar {
    background: #24439b;
    color: white;
    padding: 20px 6%;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-size: 28px;
    font-weight: bold;
}

.nav-links a {
    color: white;
    text-decoration: none;
    margin-left: 25px;
}

.container {
    max-width: 1100px;
    margin: 40px auto;
    padding: 0 20px;
}

.confirmed {
    display: inline-block;
    background: #d9fbe5;
    color: #087a35;
    padding: 10px 18px;
    border-radius: 20px;
    font-weight: bold;
    margin-bottom: 15px;
}

h1 {
    margin-bottom: 5px;
}

.subtitle {
    color: #64748b;
    margin-bottom: 30px;
}

/* MAIN CARD */

.queue-card {
    background: white;
    border-radius: 20px;
    padding: 30px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.08);
}

.card-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.card-header h2 {
    margin: 0;
}

.live-status {
    color: #16a34a;
    font-weight: bold;
}

.live-dot {
    display: inline-block;
    width: 10px;
    height: 10px;
    background: #22c55e;
    border-radius: 50%;
    margin-right: 6px;
    animation: pulse 1.5s infinite;
}

@keyframes pulse {
    0% {
        opacity: 1;
        transform: scale(1);
    }

    50% {
        opacity: .4;
        transform: scale(1.3);
    }

    100% {
        opacity: 1;
        transform: scale(1);
    }
}

/* TOKEN */

.token-area {
    text-align: center;
    margin: 35px 0;
}

.token-label {
    color: #64748b;
    font-size: 14px;
    letter-spacing: 2px;
}

.token {
    font-size: 64px;
    font-weight: bold;
    color: #2459df;
    margin: 10px 0;
}

.status-badge {
    background: #dcfce7;
    color: #15803d;
    padding: 8px 18px;
    border-radius: 20px;
    font-weight: bold;
}

/* SERVICE */

.service-box {
    background: #f8fafc;
    padding: 20px;
    border-radius: 14px;
    margin-bottom: 25px;
}

.service-label {
    color: #64748b;
    font-size: 14px;
}

.service-name {
    font-size: 22px;
    font-weight: bold;
    margin-top: 5px;
}

/* STATS */

.stats {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
    margin-bottom: 30px;
}

.stat-card {
    background: #f8fafc;
    padding: 25px;
    border-radius: 16px;
    text-align: center;
}

.stat-icon {
    font-size: 30px;
}

.stat-value {
    display: block;
    font-size: 30px;
    font-weight: bold;
    margin: 10px 0;
}

.stat-label {
    color: #64748b;
}

/* SMART QUEUE */

.smart-queue-box {
    background: linear-gradient(135deg, #eef5ff, #f8fbff);
    border: 1px solid #cfe0ff;
    border-radius: 20px;
    padding: 28px;
}

.smart-title {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.smart-title h2 {
    margin: 0 0 20px;
}

.ai-badge {
    background: #dbeafe;
    color: #1d4ed8;
    padding: 7px 14px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: bold;
}

.live-row {
    display: flex;
    justify-content: space-between;
    padding: 18px 5px;
    border-bottom: 1px solid #dbe3ef;
}

.live-label {
    color: #475569;
}

.live-value {
    font-weight: bold;
}

.queue-alert {
    margin-top: 25px;
    padding: 18px;
    border-radius: 14px;
    text-align: center;
    font-weight: bold;
    background: #dcfce7;
    color: #166534;
}

/* BUTTON */

.refresh-area {
    text-align: center;
    margin-top: 25px;
}

.refresh-btn {
    border: none;
    background: #2861e8;
    color: white;
    padding: 14px 25px;
    border-radius: 10px;
    font-size: 16px;
    cursor: pointer;
}

.refresh-btn:hover {
    background: #174bc7;
}

.update-time {
    text-align: center;
    color: #64748b;
    margin-top: 15px;
    font-size: 14px;
}

/* ACTIONS */

.actions {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 20px;
    margin-top: 25px;
}

.action-btn {
    text-align: center;
    padding: 16px;
    border-radius: 12px;
    text-decoration: none;
    font-weight: bold;
}

.secondary-btn {
    background: #e2e8f0;
    color: #172033;
}

.primary-btn {
    background: #2861e8;
    color: white;
}

/* POPUP */

.popup-overlay {
    display: none;
    position: fixed;
    inset: 0;
    background: rgba(0,0,0,0.55);
    justify-content: center;
    align-items: center;
    z-index: 1000;
}

.popup {
    width: 420px;
    background: white;
    border-radius: 20px;
    padding: 30px;
    text-align: center;
    box-shadow: 0 20px 50px rgba(0,0,0,0.25);
}

.popup h2 {
    margin-top: 0;
}

.popup-token {
    font-size: 48px;
    font-weight: bold;
    color: #2861e8;
    margin: 15px;
}

.popup-row {
    display: flex;
    justify-content: space-between;
    padding: 12px;
    border-bottom: 1px solid #eee;
}

.close-btn {
    margin-top: 20px;
    border: none;
    background: #2861e8;
    color: white;
    padding: 12px 25px;
    border-radius: 10px;
    cursor: pointer;
}

/* NO QUEUE */

.no-queue {
    background: white;
    padding: 50px;
    text-align: center;
    border-radius: 20px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.08);
}

.book-btn {
    display: inline-block;
    background: #2861e8;
    color: white;
    padding: 14px 25px;
    border-radius: 10px;
    text-decoration: none;
    margin-top: 15px;
}

@media(max-width: 700px) {

    .stats {
        grid-template-columns: 1fr;
    }

    .actions {
        grid-template-columns: 1fr;
    }

    .smart-title {
        flex-direction: column;
        align-items: flex-start;
    }

    .popup {
        width: 90%;
    }

}

</style>

</head>

<body>

<!-- NAVBAR -->

<div class="navbar">

    <div class="logo">
        🎫 SmartQueue
    </div>

    <div class="nav-links">

        <a href="dashboard.jsp">
            🏠 Dashboard
        </a>

        <a href="LogoutServlet">
            Logout
        </a>

    </div>

</div>


<div class="container">

<%
if (status == null) {
%>

    <div class="no-queue">

        <h1>🎫 No Active Queue</h1>

        <p>
            You currently don't have an active waiting token.
        </p>

        <a
            class="book-btn"
            href="bookAppointment.jsp">

            📅 Book Appointment

        </a>

    </div>

<%
} else {
%>


<div class="confirmed">
    ✓ Appointment Confirmed
</div>

<h1>🎫 Your Queue Ticket</h1>

<p class="subtitle">
    Keep this page open to monitor your queue in real time.
</p>


<div class="queue-card">


    <!-- HEADER -->

    <div class="card-header">

        <h2>
            Live Queue Status
        </h2>

        <div class="live-status">

            <span class="live-dot"></span>

            LIVE

        </div>

    </div>


    <!-- TOKEN -->

    <div class="token-area">

        <div class="token-label">
            YOUR TOKEN
        </div>

        <div
            class="token"
            id="tokenNumber">

            <%= status.getTokenNumber() %>

        </div>

        <span
            class="status-badge"
            id="queueStatus">

            🟢 <%= status.getStatus() %>

        </span>

    </div>


    <!-- SERVICE -->

    <div class="service-box">

        <div class="service-label">
            SERVICE
        </div>

        <div
            class="service-name"
            id="serviceName">

            <%= status.getServiceName() %>

        </div>

    </div>


    <!-- STATS -->

    <div class="stats">

        <div class="stat-card">

            <div class="stat-icon">
                👥
            </div>

            <span
                class="stat-value"
                id="peopleAhead">

                <%= status.getPeopleAhead() %>

            </span>

            <span class="stat-label">
                People Ahead
            </span>

        </div>


        <div class="stat-card">

            <div class="stat-icon">
                ⏱️
            </div>

            <span
                class="stat-value"
                id="estimatedWait">

                <%= status.getEstimatedWait() %> min

            </span>

            <span class="stat-label">
                Estimated Wait
            </span>

        </div>


        <div class="stat-card">

            <div class="stat-icon">
                📊
            </div>

            <span
                class="stat-value"
                id="queueHealth">

                Checking...

            </span>

            <span class="stat-label">
                Queue Health
            </span>

        </div>

    </div>


    <!-- SMART QUEUE -->

    <div class="smart-queue-box">

        <div class="smart-title">

            <h2>
                🧠 Smart Queue Intelligence
            </h2>

            <span class="ai-badge">
                LIVE ANALYSIS
            </span>

        </div>


        <div class="live-row">

            <span class="live-label">
                👥 Current Position
            </span>

            <span
                class="live-value"
                id="smartPeopleAhead">

                <%= status.getPeopleAhead() %>
                people ahead

            </span>

        </div>


        <div class="live-row">

            <span class="live-label">
                ⏱ Estimated Waiting Time
            </span>

            <span
                class="live-value"
                id="smartEstimatedWait">

                <%= status.getEstimatedWait() %>
                minutes

            </span>

        </div>


        <div class="live-row">

            <span class="live-label">
                📊 Queue Condition
            </span>

            <span
                class="live-value"
                id="smartQueueHealth">

                Checking...

            </span>

        </div>


        <div
            id="queueAlert"
            class="queue-alert">

            🟢 Queue is moving normally.

        </div>


        <!-- BUTTON -->

        <div class="refresh-area">

            <button
                type="button"
                class="refresh-btn"
                onclick="openLiveQueuePanel()">

                🔄 Check Live Status

            </button>

        </div>


        <div class="update-time">

            Last updated:
            <span id="lastUpdated">
                Just now
            </span>

        </div>

    </div>


</div>


<!-- ACTIONS -->

<div class="actions">

    <a
        href="dashboard.jsp"
        class="action-btn secondary-btn">

        🏠 Dashboard

    </a>

    <a
        href="bookAppointment.jsp"
        class="action-btn primary-btn">

        📅 New Appointment

    </a>

</div>


<p style="text-align:center;color:#64748b;margin-top:25px;">

    🔒 Your queue information is securely associated with your account.

</p>


<%
}
%>

</div>


<!-- =========================================
     LIVE STATUS POPUP
     ========================================= -->

<div
    id="livePopup"
    class="popup-overlay">

    <div class="popup">

        <h2>
            📡 Live Queue Update
        </h2>

        <p>
            Your latest queue information
        </p>

        <div
            class="popup-token"
            id="popupToken">

            --

        </div>


        <div class="popup-row">

            <span>
                👥 People Ahead
            </span>

            <strong id="popupPeople">
                --
            </strong>

        </div>


        <div class="popup-row">

            <span>
                ⏱ Estimated Wait
            </span>

            <strong id="popupWait">
                --
            </strong>

        </div>


        <div class="popup-row">

            <span>
                📊 Status
            </span>

            <strong id="popupStatus">
                --
            </strong>

        </div>


        <p id="popupMessage">
            Checking latest queue...
        </p>


        <button
            class="close-btn"
            onclick="closeLiveQueuePanel()">

            Close

        </button>

    </div>

</div>


<%
if (status != null) {
%>

<script>

function openLiveQueuePanel() {

    var popup =
        document.getElementById("livePopup");

    popup.style.display = "flex";


    var tokenNumber =
        document.getElementById("tokenNumber").innerText.trim();


    document.getElementById("popupMessage").innerText =
        "Checking latest queue information...";


    fetch(
        "QueueLiveStatusServlet?tokenNumber="
        + encodeURIComponent(tokenNumber)
    )

    .then(function(response) {

        return response.json();

    })

    .then(function(data) {

        if (data.success) {

            document.getElementById("popupToken").innerText =
                data.tokenNumber;

            document.getElementById("popupPeople").innerText =
                data.peopleAhead + " people";

            document.getElementById("popupWait").innerText =
                data.estimatedWait + " minutes";

            document.getElementById("popupStatus").innerText =
                data.status;


            document.getElementById("peopleAhead").innerText =
                data.peopleAhead;

            document.getElementById("estimatedWait").innerText =
                data.estimatedWait + " min";

            document.getElementById("smartPeopleAhead").innerText =
                data.peopleAhead + " people ahead";

            document.getElementById("smartEstimatedWait").innerText =
                data.estimatedWait + " minutes";


            /* QUEUE HEALTH */

            var health = "NORMAL";

            if (data.peopleAhead >= 10) {

                health = "BUSY";

            }
            else if (data.peopleAhead >= 5) {

                health = "MODERATE";

            }


            document.getElementById("queueHealth").innerText =
                health;

            document.getElementById("smartQueueHealth").innerText =
                health;


            /* ALERT */

            if (data.peopleAhead >= 10) {

                document.getElementById("queueAlert").innerText =
                    "🔴 Queue is very busy. Please be patient.";

            }
            else if (data.peopleAhead >= 5) {

                document.getElementById("queueAlert").innerText =
                    "🟡 Moderate queue. Your turn is approaching.";

            }
            else {

                document.getElementById("queueAlert").innerText =
                    "🟢 Queue is moving normally.";

            }


            document.getElementById("popupMessage").innerText =
                "✅ Queue information updated just now.";


            document.getElementById("lastUpdated").innerText =
                new Date().toLocaleTimeString();

        }
        else {

            document.getElementById("popupMessage").innerText =
                "⚠️ " + data.message;

        }

    })

    .catch(function(error) {

        console.log(error);

        document.getElementById("popupMessage").innerText =
            "❌ Unable to get live queue information.";

    });

}


function closeLiveQueuePanel() {

    document.getElementById("livePopup").style.display =
        "none";

}

</script>

<%
}
%>

</body>

</html>