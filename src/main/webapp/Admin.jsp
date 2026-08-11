 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Login</title>

<style>

/* RESET */
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

/* BACKGROUND */
body{
    height:100vh;
    display:flex;
    flex-direction:column;
    background: linear-gradient(-45deg,#0f2027,#203a43,#2c5364,#00c6ff);
    background-size:400% 400%;
    animation: gradientMove 12s ease infinite;
    color:white;
}

@keyframes gradientMove{
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

/* NAVBAR */
.navbar{
    padding:15px 40px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    background:rgba(0,0,0,0.4);
    backdrop-filter:blur(10px);
}

.logo{
    font-size:22px;
    font-weight:bold;
}

.nav-links a{
    margin-left:15px;
    text-decoration:none;
    color:white;
    padding:8px 14px;
    border-radius:8px;
    background:rgba(255,255,255,0.1);
    transition:0.3s;
}

.nav-links a:hover{
    background:#00c6ff;
}

/* MAIN LAYOUT */
.main{
    flex:1;
    display:flex;
}

/* LEFT SIDE (branding) */
.left{
    flex:1;
    display:flex;
    flex-direction:column;
    justify-content:center;
    padding:60px;
}

.left h1{
    font-size:40px;
    margin-bottom:15px;
}

.left span{
    color:#00c6ff;
}

.left p{
    opacity:0.8;
    font-size:16px;
    max-width:400px;
}

/* RIGHT SIDE (login) */
.right{
    flex:1;
    display:flex;
    justify-content:center;
    align-items:center;
}

/* LOGIN CARD */
.card{
    width:380px;
    padding:40px;
    border-radius:20px;
    background:rgba(255,255,255,0.1);
    backdrop-filter:blur(18px);
    box-shadow:0 10px 40px rgba(0,0,0,0.5);
    text-align:center;
}

/* TITLE */
.card h2{
    margin-bottom:25px;
}

/* INPUT GROUP */
.input-group{
    margin-bottom:18px;
    text-align:left;
}

.input-group label{
    font-size:13px;
}

.input-group input{
    width:100%;
    padding:12px;
    margin-top:5px;
    border:none;
    border-radius:10px;
    background:rgba(255,255,255,0.2);
    color:white;
}

.input-group input:focus{
    outline:none;
    background:rgba(255,255,255,0.3);
}

/* BUTTON */
button{
    width:100%;
    padding:12px;
    border:none;
    border-radius:10px;
    background:linear-gradient(135deg,#00c6ff,#0072ff);
    color:white;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

button:hover{
    transform:scale(1.05);
}

/* FOOTER */
.footer{
    text-align:center;
    padding:10px;
    font-size:12px;
    opacity:0.7;
}

/* RESPONSIVE */
@media(max-width:900px){
    .main{
        flex-direction:column;
    }
    .left{
        text-align:center;
        padding:30px;
    }
}

</style>

</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="logo">✈ Airline Admin</div>
    <div class="nav-links">
        <a href="index.html">Home</a>
        <a href="Admin.jsp">Admin</a>
        <a href="Plogin.html">Passenger</a>
    </div>
</div>

<!-- MAIN -->
<div class="main">

    <!-- LEFT SIDE -->
    <div class="left">
        <h1>Manage Your <span>Airline System</span></h1>
        <p>Secure admin access to manage flights, bookings, and passengers efficiently with a modern dashboard experience.</p>
    </div>

    <!-- RIGHT SIDE -->
    <div class="right">
        <div class="card">

            <h2>Admin Login</h2>

            <form method="post" action="admin-login">

                <div class="input-group">
                    <label>Username</label>
                    <input type="text" name="username" placeholder="Enter username" required>
                </div>

                <div class="input-group">
                    <label>Password</label>
                    <input type="password" name="password" placeholder="Enter password" required>
                </div>

                <button type="submit">Login</button>

            </form>

        </div>
    </div>

</div>

<!-- FOOTER -->
<div class="footer">
    © 2026 Airline Reservation System
</div>

</body>
</html>