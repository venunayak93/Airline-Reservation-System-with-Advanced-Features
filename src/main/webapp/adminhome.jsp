<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Dashboard</title>

<!-- Icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

/* Background */
body {
    height: 100vh;
    background:
        linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
        url('Images/plane.jpg');
    background-size: cover;
    background-position: center;
    color: white;
}

/* Navbar */
.navbar {
    width: 100%;
    padding: 15px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;

    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(10px);
}

.navbar h2 {
    font-weight: 500;
}

.logout-btn {
    text-decoration: none;
    background: rgba(220,53,69,0.8);
    padding: 8px 18px;
    border-radius: 8px;
    color: white;
    transition: 0.3s;
}

.logout-btn:hover {
    background: rgba(176,42,55,1);
    transform: scale(1.05);
}

/* Main Section */
.main {
    padding: 40px;
}

/* Dashboard Heading */
.dashboard-title {
    text-align: center;
    margin-bottom: 40px;
}

.dashboard-title h1 {
    font-size: 32px;
    margin-bottom: 10px;
}

.dashboard-title p {
    opacity: 0.8;
}

/* Cards Grid */
.grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 30px;
    max-width: 900px;
    margin: auto;
}

/* Card */
.card {
    padding: 30px;
    border-radius: 18px;
    text-align: center;

    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(15px);
    border: 1px solid rgba(255,255,255,0.2);

    box-shadow: 0 8px 32px rgba(0,0,0,0.3);
    transition: 0.3s;
}

.card:hover {
    transform: translateY(-8px) scale(1.02);
}

/* Icons */
.card i {
    font-size: 40px;
    margin-bottom: 15px;
    color: #00c6ff;
}

/* Card Title */
.card h3 {
    margin-bottom: 10px;
}

/* Card Description */
.card p {
    font-size: 14px;
    opacity: 0.8;
    margin-bottom: 20px;
}

/* Button */
.card a {
    text-decoration: none;
    padding: 10px 20px;
    border-radius: 8px;
    background: linear-gradient(to right, #00c6ff, #0072ff);
    color: white;
    transition: 0.3s;
}

.card a:hover {
    background: linear-gradient(to right, #0072ff, #0056b3);
}

</style>

</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <h2> Airline Admin Panel</h2>
    <a href="Admin.jsp" class="logout-btn">Logout</a>
</div>

<!-- Main -->
<div class="main">

    <div class="dashboard-title">
        <h1>Admin Dashboard</h1>
        <p>Manage flights, bookings, and system operations</p>
    </div>

    <div class="grid">

        <!-- Add Flight -->
        <div class="card">
            <i class="fas fa-plane-departure"></i>
            <h3>Add Flight</h3>
            <p>Create and schedule new flights in the system.</p>
            <a href="flights.jsp">Open</a>
        </div>

        <!-- Flight List -->
        <div class="card">
            <i class="fas fa-list"></i>
            <h3>Flight List</h3>
            <p>View and manage all available flights.</p>
            <a href="flightlist.jsp">Open</a>
        </div>

        <!-- Ticket Enquiry -->
        <div class="card">
            <i class="fas fa-ticket-alt"></i>
            <h3>Ticket Enquiry</h3>
            <p>Check booking details and ticket availability.</p>
            <a href="flightbooking.jsp">Open</a>
        </div> 

    </div>

</div>

</body>
</html>