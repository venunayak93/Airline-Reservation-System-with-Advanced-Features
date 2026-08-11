<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.ResultSet"%>

<!DOCTYPE html>
<html>
<head>
<title>Available Flights</title>

<style>

/* SAME UI (NO CHANGE) */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

body {
    min-height: 100vh;
    background: linear-gradient(rgba(0,0,0,0.65), rgba(0,0,0,0.65)),
                url('Images/plane1.jpg');
    background-size: cover;
    background-position: center;
    color: white;
}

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

h2 {
    text-align: center;
    margin: 30px 0;
    font-weight: 500;
}

.table-container {
    width: 95%;
    margin: auto;
    background: rgba(255,255,255,0.08);
    backdrop-filter: blur(12px);
    border-radius: 15px;
    padding: 20px;
    box-shadow: 0 10px 35px rgba(0,0,0,0.4);
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th {
    background: linear-gradient(to right, #00c6ff, #0072ff);
    color: white;
    padding: 12px;
}

td {
    padding: 12px;
    text-align: center;
    background: rgba(255,255,255,0.05);
}

tr:hover td {
    background: rgba(255,255,255,0.15);
}

input[type="submit"] {
    background: linear-gradient(to right, #28a745, #218838);
    color: white;
    border: none;
    padding: 8px 14px;
    border-radius: 6px;
    cursor: pointer;
}

input[type="submit"]:hover {
    transform: scale(1.05);
}

.no-data {
    text-align: center;
    margin-top: 50px;
    font-size: 20px;
}

.footer {
    text-align: center;
    margin: 20px;
}

.footer a {
    color: white;
    text-decoration: none;
    opacity: 0.8;
}

</style>

</head>

<body>

<div class="navbar">
    <div class="logo">✈ Airline Reservation System</div>

    <div class="nav-links">
        <a href="Phome.html">Home</a>
        <a href="BookFlight.jsp">Search</a>
        <a href="MyTicket.jsp">My Tickets</a>
        <a href="Plogin.html">Logout</a>
    </div>
</div>

<h2>Available Flights</h2>

<%
if(request.getAttribute("result") != null){

    ResultSet rs = (ResultSet) request.getAttribute("result");
    String date = (String) request.getAttribute("date");
%>

<div class="table-container">

<table>
<tr>
<th>Flight ID</th>
<th>Name</th>
<th>Source</th>
<th>Destination</th>
<th>Departure</th>
<th>Arrival</th>
<th>Seats</th>
<th>Cost</th>
<th>Action</th>
</tr>

<%
while(rs.next()){
%>

<tr>

<td><%=rs.getInt("flightId")%></td>
<td><%=rs.getString("flight_name")%></td>
<td><%=rs.getString("source")%></td>
<td><%=rs.getString("destination")%></td>
<td><%=rs.getString("departure")%></td>
<td><%=rs.getString("arrival")%></td>
<td><%=rs.getInt("Available_seats")%></td>
<td>₹ <%=rs.getInt("Seat_cost")%></td>

<td>

<!-- ✅ NEW FLOW -->
<form action="SelectSeats.jsp" method="get">

<input type="hidden" name="flightId" value="<%=rs.getInt("flightId")%>">
<input type="hidden" name="flight_name" value="<%=rs.getString("flight_name")%>">
<input type="hidden" name="source" value="<%=rs.getString("source")%>">
<input type="hidden" name="destination" value="<%=rs.getString("destination")%>">
<input type="hidden" name="departure" value="<%=rs.getString("departure")%>">
<input type="hidden" name="arrival" value="<%=rs.getString("arrival")%>">
<input type="hidden" name="cost" value="<%=rs.getInt("Seat_cost")%>">
<input type="hidden" name="date" value="<%=date%>">

<input type="submit" value="Select Seats">

</form>

</td>

</tr>

<%
}
%>

</table>

</div>

<%
}else{
%>

<div class="no-data">
    ❌ No Flights Found
</div>

<%
}
%>

<div class="footer">
    <a href="BookFlight.jsp">← Back to Search</a>
</div>

</body>
</html>