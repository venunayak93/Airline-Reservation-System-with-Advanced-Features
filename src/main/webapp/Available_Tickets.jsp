<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="com.Dao.Database"%>

<!DOCTYPE html>
<html>
<head>
<title>Available Flights</title>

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
    background:url('Images/plane3.jpg') no-repeat center/cover fixed;
    color:white;
}

/* Overlay */
.overlay{
    background:rgba(0,0,0,0.7);
    min-height:100vh;
}

/* Navbar */
.navbar{
    display:flex;
    justify-content:space-between;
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
}

.nav-links a:hover{
    background:rgba(255,255,255,0.2);
}

/* Hero */
.hero{
    text-align:center;
    padding:40px 20px;
}

.hero h1{
    font-size:36px;
    margin-bottom:10px;
}

.hero p{
    opacity:0.8;
}

/* Flight Cards Grid */
.grid{
    width:90%;
    margin:auto;
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(280px,1fr));
    gap:20px;
    padding:20px 0;
}

/* Card */
.card{
    background:rgba(255,255,255,0.1);
    border-radius:15px;
    padding:20px;
    backdrop-filter:blur(12px);
    box-shadow:0 8px 30px rgba(0,0,0,0.5);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-5px);
}

/* Card Content */
.card h3{
    margin-bottom:10px;
}

.route{
    font-size:18px;
    margin:10px 0;
}

.info{
    font-size:14px;
    opacity:0.9;
}

/* Price */
.price{
    margin:10px 0;
    font-size:20px;
    font-weight:bold;
    color:#00ffcc;
}

/* Booking */
.card form{
    margin-top:10px;
}

.card input[type="submit"]{
    margin-top:10px;
    width:100%;
    padding:10px;
    border:none;
    border-radius:8px;
    background:linear-gradient(135deg,#28a745,#1e7e34);
    color:white;
    cursor:pointer;
}

/* Footer */
.footer{
    text-align:center;
    padding:20px;
}

</style>

</head>

<body>

<div class="overlay">

<!-- Navbar -->
<div class="navbar">
    <div class="logo">✈ Airline System</div>
    <div class="nav-links">
        <a href="Phome.html">Home</a>
        <a href="MyTicket.jsp">My Tickets</a>
        <a href="Plogin.html">Logout</a>
    </div>
</div>

<!-- Hero -->
<div class="hero">
    <h1>Find Your Perfect Flight</h1>
    <p>Book flights quickly and easily</p>
</div>

<!-- Flight Cards -->
<div class="grid">

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{
    con = Database.getConnection();

    // ✅ DELETE EXPIRED FLIGHTS
    PreparedStatement deleteExpired = con.prepareStatement(
        "DELETE FROM flights WHERE " +
        "(flight_date < CURDATE()) OR " +
        "(flight_date = CURDATE() AND departure <= CURTIME())"
    );
    deleteExpired.executeUpdate();

    // ✅ FETCH ONLY ACTIVE FLIGHTS
    ps = con.prepareStatement(
        "SELECT * FROM flights WHERE " +
        "(flight_date > CURDATE()) OR " +
        "(flight_date = CURDATE() AND departure > CURTIME())"
    );

    rs = ps.executeQuery();

    while(rs.next()){
%>

<div class="card">

<h3><%=rs.getString("flight_name")%></h3>

<div class="route">
    <%=rs.getString("source")%> ➝ <%=rs.getString("destination")%>
</div>

<div class="info">
    📅 Date: <%=rs.getDate("flight_date")%>
</div>

<div class="info">
    🕒 Departure: <%=rs.getString("departure")%> <br>
    🕒 Arrival: <%=rs.getString("arrival")%>
</div>

<div class="info">
    💺 Seats Available: <%=rs.getInt("Available_seats")%>
</div>

<div class="price">
    ₹ <%=rs.getInt("Seat_cost")%>
</div>

<form action="Booking.jsp" method="post">

<input type="hidden" name="flightId" value="<%=rs.getInt("flightId")%>">
<input type="hidden" name="flight_name" value="<%=rs.getString("flight_name")%>">
<input type="hidden" name="source" value="<%=rs.getString("source")%>">
<input type="hidden" name="destination" value="<%=rs.getString("destination")%>">
<input type="hidden" name="departure" value="<%=rs.getString("departure")%>">
<input type="hidden" name="arrival" value="<%=rs.getString("arrival")%>">
<input type="hidden" name="cost" value="<%=rs.getInt("Seat_cost")%>">
<input type="hidden" name="date" value="<%=rs.getDate("flight_date")%>">

<input type="submit" value="Book Now">

</form>

</div>

<%
    }

}catch(Exception e){
    out.println("<h3 style='color:red;text-align:center;'>Error: "+e.getMessage()+"</h3>");
    e.printStackTrace();
}finally{
    try{ if(rs!=null) rs.close(); }catch(Exception e){}
    try{ if(ps!=null) ps.close(); }catch(Exception e){}
    try{ if(con!=null) con.close(); }catch(Exception e){}
}
%>

</div>

<!-- Footer -->
<div class="footer">
    <p>© 2026 Airline Reservation System</p>
</div>

</div>

</body>
</html>