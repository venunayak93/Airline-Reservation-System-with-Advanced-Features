<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Passenger Registration</title>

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
    background: linear-gradient(135deg, #2c3e50, #4ca1af);
    color: white;
}

/* Fix dropdown background */
select {
    background: rgba(255, 255, 255, 0.2);
    color: white;
}

/* Fix dropdown options (important) */
select option {
    background: #2c3e50;   /* dark background */
    color: white;
}

select {
    appearance: none;
    -webkit-appearance: none;
    -moz-appearance: none;
    cursor: pointer;
}

/* Navbar */
.navbar {
    width: 100%;
    padding: 15px 40px;
    background: rgba(0,0,0,0.4);
    backdrop-filter: blur(10px);
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.navbar h2 {
    font-weight: 500;
}

.nav-links a {
    margin-left: 20px;
    text-decoration: none;
    color: white;
    padding: 6px 12px;
    border-radius: 6px;
    transition: 0.3s;
}

.nav-links a:hover {
    background: rgba(255,255,255,0.2);
}

/* Center Layout */
.main {
    height: calc(100vh - 70px);
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Glass Card */
.card {
    width: 100%;
    max-width: 450px;
    padding: 35px;
    border-radius: 18px;
    background: rgba(255, 255, 255, 0.1);
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
    backdrop-filter: blur(12px);
    border: 1px solid rgba(255,255,255,0.2);
}

/* Heading */
.card h2 {
    text-align: center;
    margin-bottom: 20px;
}

/* Form */
.form-group {
    margin-bottom: 15px;
}

label {
    font-size: 14px;
    margin-bottom: 5px;
    display: block;
}

input, select {
    width: 100%;
    padding: 11px;
    border-radius: 8px;
    border: none;
    outline: none;
    background: rgba(255, 255, 255, 0.2);
    color: white;
}

input::placeholder {
    color: rgba(255,255,255,0.7);
}

input:focus, select:focus {
    background: rgba(255,255,255,0.3);
}

/* Button */
.btn-submit {
    width: 100%;
    padding: 12px;
    margin-top: 10px;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
    background: linear-gradient(to right, #00c6ff, #0072ff);
    color: white;
    transition: 0.3s;
}

.btn-submit:hover {
    transform: translateY(-2px);
    background: linear-gradient(to right, #0072ff, #0056b3);
}

/* Message */
.msg {
    text-align: center;
    margin-bottom: 10px;
    color: #00ffcc;
}

/* Footer */
.footer {
    text-align: center;
    margin-top: 10px;
    font-size: 14px;
}

.footer a {
    color: white;
    text-decoration: none;
    opacity: 0.8;
}

.footer a:hover {
    opacity: 1;
    text-decoration: underline;
}

</style>

</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <h2>Passenger Registration</h2>
    <div class="nav-links">
        <a href="index.html">Home</a>
        <a href="Plogin.html">Login</a>
    </div>
</div>

<!-- Message -->
<div class="main">
    <div class="card">

        <%
        String msg = request.getParameter("msg");
        if (msg != null) {
        %>
            <div class="msg"><%= msg %></div>
        <% } %>

        <h2>Register & Book </h2>

        <form action="register_passenger" method="POST">

            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="fullname" required>
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" required>
            </div>

            <div class="form-group">
                <label>Phone Number</label>
                <input type="tel" name="phone" required>
            </div>

            <div class="form-group">
                <label>Gender</label>
                <select name="gender" required>
                    <option value="" disabled selected>Select Gender</option>
                    <option value="Male">Male</option>
                    <option value="Female">Female</option>
                    <option value="Other">Other</option>
                </select>
            </div>

            <div class="form-group">
                <label>Passport Number</label>
                <input type="text" name="passport" required>
            </div>

            <div class="form-group">
                <label>Credit Card Number</label>
                <input type="text" name="creditcard" maxlength="16" pattern="\d{16}" placeholder="1234567890123456" required>
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" required>
            </div>

            <button type="submit" class="btn-submit">Register</button>

        </form>

        <div class="footer">
            Already have an account? <a href="Plogin.html">Login here</a>
        </div>

    </div>
</div>

</body>
</html>