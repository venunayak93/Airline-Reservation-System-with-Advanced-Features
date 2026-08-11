<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Booking Confirmation</title>

<style>

/* Reset */
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

/* Background */
body{
    min-height:100vh;
    background:url('Images/plane1.jpg') no-repeat center/cover fixed;
    color:white;
}

/* Overlay */
body::before{
    content:"";
    position:fixed;
    top:0;
    left:0;
    width:100%;
    height:100%;
    background:rgba(0,0,0,0.7);
    z-index:-1;
}

/* Navbar */
.navbar{
    width:100%;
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
    color:white;
    text-decoration:none;
    margin-left:20px;
    padding:6px 12px;
    border-radius:6px;
    transition:0.3s;
}

.nav-links a:hover{
    background:rgba(255,255,255,0.2);
}

/* Center wrapper */
.wrapper{
    display:flex;
    justify-content:center;
    align-items:center;
    height:calc(100vh - 70px); /* minus navbar height */
}

/* Main Card */
.container{
    width:420px;
    padding:25px;
    border-radius:18px;
    background:rgba(255,255,255,0.1);
    backdrop-filter:blur(15px);
    box-shadow:0 10px 40px rgba(0,0,0,0.5);
}

/* Title */
h2{
    text-align:center;
    margin-bottom:20px;
}

/* Summary */
.summary{
    background:rgba(255,255,255,0.08);
    padding:15px;
    border-radius:10px;
    margin-bottom:20px;
}

.summary p{
    margin:6px 0;
    font-size:14px;
}

/* Inputs */
label{
    font-size:13px;
    opacity:0.8;
}

input{
    width:100%;
    padding:10px;
    margin:8px 0 15px;
    border:none;
    border-radius:8px;
    outline:none;
    background:rgba(255,255,255,0.15);
    color:white;
}

input::placeholder{
    color:#ddd;
}

input:focus{
    background:rgba(255,255,255,0.25);
}

/* Button */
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

/* Row */
.row{
    display:flex;
    gap:10px;
}

.row div{
    flex:1;
}

</style>

</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <div class="logo">✈ Airline Reservation System</div>

    <div class="nav-links">
        <a href="Phome.html">Home</a>
        <a href="MyTicket.jsp">My Tickets</a>
        <a href="Plogin.html">Logout</a>
    </div>
</div>

<!-- Centered Content -->
<div class="wrapper">

<div class="container">

<h2>💳 Confirm Payment</h2>

<div class="summary">
    <p><b>Flight:</b> <%=session.getAttribute("flightName")%></p>
    <p><b>Tickets:</b> <%=session.getAttribute("tickets")%></p>
    <p><b>Total Cost:</b> ₹ <%=session.getAttribute("cost")%></p>
    <p><b>Seats:</b> <%=session.getAttribute("selectedSeats")%></p>
</div>

<form action="processPayment.jsp" method="post">

<input type="hidden" name="bookingId" value="<%=session.getAttribute("bookingId")%>">

<label>Card Number</label>
<input type="text" name="cardNumber" placeholder="1234 5678 9012 3456" required>

<div class="row">
    <div>
        <label>Expiry</label>
        <input type="text" name="expDate" placeholder="MM/YY" required>
    </div>

    <div>
        <label>CVV</label>
        <input type="text" name="cvv" placeholder="123" required>
    </div>
</div>

<button type="submit">Pay Now</button>

</form>

</div>

</div>

</body>
</html>