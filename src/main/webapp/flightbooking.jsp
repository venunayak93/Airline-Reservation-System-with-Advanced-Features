<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.Dao.Database" %>

<!DOCTYPE html>
<html>
<head>
<title>Flight Bookings</title>

<style>

/* Reset */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

/* Background */
body {
    min-height: 100vh;
    background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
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
    background: rgba(0,0,0,0.5);
    backdrop-filter: blur(10px);
    position: fixed;
    top: 0;
}

.navbar h2 {
    font-weight: 500;
}

.logout {
    text-decoration: none;
    background: #dc3545;
    padding: 8px 15px;
    border-radius: 6px;
    color: white;
}

/* Main */
.main {
    margin-top: 100px;
    padding: 20px;
}

/* Table Container */
.table-container {
    width: 95%;
    margin: auto;
    padding: 25px;
    border-radius: 15px;
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(12px);
    box-shadow: 0 8px 32px rgba(0,0,0,0.3);
    overflow-x: auto;
}

/* Title */
h2 {
    text-align: center;
    margin-bottom: 20px;
}

/* Table */
table {
    width: 100%;
    border-collapse: collapse;
}

/* Header */
th {
    padding: 14px;
    background: rgba(0,123,255,0.7);
}

/* Cells */
td {
    padding: 14px;
    text-align: center;
    background: rgba(255,255,255,0.1);
}

/* Hover */
tr:hover td {
    background: rgba(255,255,255,0.2);
}

/* Status */
.confirmed {
    color: #00ff99;
    font-weight: bold;
}

.cancelled {
    color: #ff4d4d;
    font-weight: bold;
}

/* Back Button */
.btn-container {
    text-align: center;
    margin-top: 20px;
}

.btn {
    text-decoration: none;
    background: #6c757d;
    color: white;
    padding: 10px 20px;
    border-radius: 6px;
}

</style>

</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <h2>Airline Reservation System</h2>
    <a href="Admin.jsp" class="logout">Logout</a>
</div>

<!-- Main -->
<div class="main">

<div class="table-container">

<h2>Flight Booking Details</h2>

<table>

<tr>
<th>ID</th>
<th>Flight</th>
<th>Source</th>
<th>Destination</th>
<th>Departure</th>
<th>Arrival</th>
<th>Date</th>
<th>Passenger</th>
<th>Tickets</th>
<th>Seats</th>
<th>Cost</th>
<th>Status</th>
</tr>

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{
    con = Database.getConnection();
    ps = con.prepareStatement("SELECT * FROM bookings");
    rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>
<td><%=rs.getInt("booking_id")%></td>
<td><%=rs.getString("flight_name")%></td>
<td><%=rs.getString("source")%></td>
<td><%=rs.getString("destination")%></td>
<td><%=rs.getString("departure")%></td>
<td><%=rs.getString("arrival")%></td>
<td><%=rs.getDate("departure_date")%></td>
<td><%=rs.getString("passenger_id")%></td>
<td><%=rs.getInt("tickets")%></td>
<td><%=rs.getString("seats")%></td>
<td>₹ <%=rs.getDouble("cost")%></td>

<td>
<%
String status = rs.getString("Status");

if("Confirmed".equalsIgnoreCase(status)){
%>
<span class="confirmed"><%=status%></span>
<%
}else{
%>
<span class="cancelled"><%=status%></span>
<%
}
%>
</td>

</tr>

<%
    }

}catch(Exception e){
%>
<tr>
<td colspan="12">Error loading bookings</td>
</tr>
<%
}finally{
    try{ if(rs!=null) rs.close(); }catch(Exception e){}
    try{ if(ps!=null) ps.close(); }catch(Exception e){}
    try{ if(con!=null) con.close(); }catch(Exception e){}
}
%>

</table>

<div class="btn-container">
    <a href="adminhome.jsp" class="btn">Back</a>
</div>

</div>

</div>

</body>
</html>