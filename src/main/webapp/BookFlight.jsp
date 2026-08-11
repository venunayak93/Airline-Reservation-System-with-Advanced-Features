<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Airline Reservation System - Book Flight</title>

<style>

/* Reset */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

/* Background with Image */
body {
    height: 100vh;
    background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
                url('Images/plane1.jpg');
    background-size: cover;
    background-position: center;
    color: white;
}

/* Navbar */
.navbar {
    width: 100%;
    padding: 18px 50px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: rgba(0,0,0,0.5);
    backdrop-filter: blur(10px);
}

.logo {
    font-size: 22px;
    font-weight: 600;
    letter-spacing: 1px;
}

.nav-links a {
    margin-left: 20px;
    text-decoration: none;
    color: white;
    padding: 8px 14px;
    border-radius: 6px;
    transition: 0.3s;
    font-size: 14px;
}

.nav-links a:hover {
    background: rgba(255,255,255,0.2);
}

/* Main Layout */
.main {
    height: calc(100vh - 80px);
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Glass Card */
.form-container {
    width: 100%;
    max-width: 520px;
    padding: 40px;
    border-radius: 20px;
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(15px);
    box-shadow: 0 10px 40px rgba(0,0,0,0.4);
    border: 1px solid rgba(255,255,255,0.2);
}

/* Heading */
.form-container h2 {
    text-align: center;
    margin-bottom: 25px;
    font-weight: 500;
}

/* Inputs */
.input-group {
    margin-bottom: 20px;
    position: relative;
}

label {
    font-size: 14px;
    margin-bottom: 6px;
    display: block;
}

input {
    width: 100%;
    padding: 13px;
    border-radius: 10px;
    border: none;
    outline: none;
    background: rgba(255,255,255,0.2);
    color: white;
    font-size: 14px;
}

input::placeholder {
    color: rgba(255,255,255,0.7);
}

input:focus {
    background: rgba(255,255,255,0.3);
}

/* Button */
button {
    width: 100%;
    padding: 14px;
    border: none;
    border-radius: 10px;
    font-size: 16px;
    cursor: pointer;
    background: linear-gradient(to right, #00c6ff, #0072ff);
    color: white;
    transition: 0.3s;
    font-weight: 500;
}

button:hover {
    transform: translateY(-2px);
    background: linear-gradient(to right, #0072ff, #0056b3);
}

/* Footer */
.footer {
    text-align: center;
    margin-top: 15px;
}

.footer a {
    color: white;
    text-decoration: none;
    opacity: 0.8;
    font-size: 14px;
}

.footer a:hover {
    opacity: 1;
    text-decoration: underline;
}

/* Small subtitle */
.subtitle {
    text-align: center;
    font-size: 13px;
    margin-bottom: 20px;
    opacity: 0.8;
}

</style>

</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <div class="logo">✈ Airline Reservation System</div>
    
    <div class="nav-links">
        <a href="Phome.html">Home</a>
        <a href="Available_Tickets.jsp">Flights</a>
        <a href="MyTicket.jsp">My Tickets</a>
        <a href="Plogin.html">Logout</a>
    </div>
</div>

<!-- Main -->
<div class="main">
    <div class="form-container">
        <h2>Search Flights</h2>
        <div class="subtitle">Find and book your perfect journey</div>

        <form action="BookFlight" method="post">

            <div class="input-group">
                <label>From</label>
                <input type="text" name="from" placeholder="Enter departure city" required>
            </div>

            <div class="input-group">
                <label>To</label>
                <input type="text" name="to" placeholder="Enter destination city" required>
            </div>

            <!-- <div class="input-group">
                <label>Departure Date</label>
                <input type="date" name="departure-date" required>
            </div> -->

            <button type="submit">Search Flights</button>

        </form>

        <div class="footer">
            <a href="Phome.html">← Back to Dashboard</a>
        </div>
    </div>
</div>

</body>
</html>