<%--  <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="com.Dao.Database"%>

<%
String passenger = (String)session.getAttribute("passenger");
Connection con = Database.getConnection();

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM bookings WHERE passenger_id=?");

ps.setString(1, passenger);
ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<title>My Tickets</title>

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
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:15px 40px;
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

/* Title */
h2{
    text-align:center;
    margin:25px 0;
}

/* Container */
.container{
    width:90%;
    margin:auto;
    padding:20px;
    border-radius:15px;
    background:rgba(255,255,255,0.08);
    backdrop-filter:blur(12px);
    box-shadow:0 10px 40px rgba(0,0,0,0.5);
    overflow-x:auto;
}

/* Table */
table{
    width:100%;
    border-collapse:collapse;
}

/* Header */
th{
    padding:12px;
    background:linear-gradient(135deg,#00c6ff,#0072ff);
}

/* Cells */
td{
    padding:12px;
    text-align:center;
    background:rgba(255,255,255,0.05);
    border-bottom:1px solid rgba(255,255,255,0.1);
}

/* Hover */
tr:hover td{
    background:rgba(255,255,255,0.15);
}

/* Cancel Button */
button{
    padding:8px 14px;
    border:none;
    border-radius:6px;
    background:linear-gradient(135deg,#ff4d4d,#cc0000);
    color:white;
    cursor:pointer;
    transition:0.3s;
}

button:hover{
    transform:scale(1.05);
}

/* Cancelled text */
.cancelled{
    color:#ff9999;
    font-weight:bold;
}

</style>

</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <div class="logo">✈ Airline Reservation System</div>
    <div class="nav-links">
        <a href="Phome.html">Home</a>
        <a href="BookFlight.jsp">Search Flights</a>
        <a href="Plogin.html">Logout</a>
    </div>
</div>

<h2>My Tickets</h2>

<div class="container">

<table>
<tr>
<th>ID</th>
<th>Flight</th>
<th>Tickets</th>
<th>Seats</th>
<th>Status</th>
<th>Action</th>
</tr>

<%
while(rs.next()){
%>

<tr>
<td><%=rs.getInt("booking_id")%></td>
<td><%=rs.getString("flight_name")%></td>
<td><%=rs.getInt("tickets")%></td>
<td><%=rs.getString("Seats")%></td>
<td><%=rs.getString("Status")%></td>

<td>
<% if(!rs.getString("Status").equals("Cancelled")){ %>

<form action="CancelTicketServlet" method="post">
<input type="hidden" name="bookingId" value="<%=rs.getInt("booking_id")%>">
<input type="hidden" name="flightId" value="<%=rs.getInt("flight_id")%>">
<input type="hidden" name="tickets" value="<%=rs.getInt("tickets")%>">
<input type="hidden" name="seats" value="<%=rs.getString("seats")%>">
<button type="submit">Cancel</button>
</form>

<% } else { %>
<span class="cancelled">Cancelled</span>
<% } %>
</td>

</tr>

<% } %>

</table>

</div>

</body>
</html> --%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%@page import="com.Dao.Database"%>

<%
String passenger = (String)session.getAttribute("passenger");

if(passenger == null){
    response.sendRedirect("Plogin.html");
    return;
}

Connection con = Database.getConnection();

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM bookings WHERE passenger_id=?");

ps.setString(1, passenger);
ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<title>My Tickets</title>

<style>
body{
    min-height:100vh;
    background:url('Images/plane1.jpg') no-repeat center/cover fixed;
    color:white;
    font-family:'Segoe UI',sans-serif;
}

.container{
    width:90%;
    margin:30px auto;
    padding:20px;
    border-radius:15px;
    background:rgba(0,0,0,0.6);
}

table{
    width:100%;
    border-collapse:collapse;
}

th{
    padding:12px;
    background:#0072ff;
}

td{
    padding:12px;
    text-align:center;
}

button{
    padding:6px 12px;
    border:none;
    background:red;
    color:white;
    border-radius:5px;
    cursor:pointer;
}

.cancelled{
    color:#ff9999;
    font-weight:bold;
}

.unable{
    color:orange;
    font-weight:bold;
}
</style>
</head>

<body>

<div class="container">

<h2 style="text-align:center;">My Tickets</h2>

<table>
<tr>
<th>ID</th>
<th>Flight</th>
<th>Tickets</th>
<th>Seats</th>
<th>Status</th>
<th>Action</th>
</tr>

<%
while(rs.next()){

String status = rs.getString("Status");

boolean canCancel = false;

if(!"Cancelled".equalsIgnoreCase(status)){
    try{

        java.sql.Date fDate = rs.getDate("departure_date");
        String depTime = rs.getString("departure");

        String dateTimeStr = fDate + " " + depTime;

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

        Date flightTime = sdf.parse(dateTimeStr);
        Date now = new Date();

        long diff = flightTime.getTime() - now.getTime();

        if(diff > 3600000){ // 1 hour
            canCancel = true;
        }

    }catch(Exception e){
        e.printStackTrace();
    }
}
%>

<tr>
<td><%=rs.getInt("booking_id")%></td>
<td><%=rs.getString("flight_name")%></td>
<td><%=rs.getInt("tickets")%></td>
<td><%=rs.getString("seats")%></td>
<td><%=status%></td>

<td>

<% if("Cancelled".equalsIgnoreCase(status)){ %>

<span class="cancelled">Cancelled</span>

<% } else if(canCancel){ %>

<form action="CancelTicketServlet" method="post">
<input type="hidden" name="bookingId" value="<%=rs.getInt("booking_id")%>">
<input type="hidden" name="flightId" value="<%=rs.getInt("flight_id")%>">
<input type="hidden" name="tickets" value="<%=rs.getInt("tickets")%>">
<button type="submit">Cancel</button>
</form>

<% } else { %>

<span class="unable">❌ Unable to cancel <br>
cancellation should be done before 1 hour
</span>

<% } %>

</td>

</tr>

<% } %>

</table>

</div>

</body>
</html>