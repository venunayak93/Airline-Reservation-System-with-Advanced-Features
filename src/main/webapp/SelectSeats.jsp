<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="com.Dao.Database" %>

<!DOCTYPE html>
<html>
<head>
<title>Select Seats</title>

<style>
body{
    font-family:'Segoe UI',sans-serif;
    background:url('Images/plane1.jpg') no-repeat center/cover;
    color:white;
    text-align:center;
}
.container{ margin-top:50px; }
.seat{
    display:inline-block;
    padding:10px 15px;
    margin:5px;
    border-radius:6px;
    cursor:pointer;
    background:#28a745;
}
.seat.selected{ background:#ffc107; }
.seat.booked{ background:#dc3545; cursor:not-allowed; }
.button {
    text-align: center;
    margin-top: 20px;
}
button{
    margin-top:20px;
    padding:10px 20px;
    background:#007bff;
    border:none;
    color:white;
    border-radius:6px;
}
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

<script>
let selectedSeats = [];

function toggleSeat(seat){
    if(seat.classList.contains("booked")) return;

    let seatNo = seat.innerText;

    if(seat.classList.contains("selected")){
        seat.classList.remove("selected");
        selectedSeats = selectedSeats.filter(s => s !== seatNo);
    }else{
        seat.classList.add("selected");
        selectedSeats.push(seatNo);
    }

    document.getElementById("selectedSeats").value = selectedSeats.join(",");
}
</script>

</head>

<body>

<div class="container">
<h2>Select Your Seats</h2>

<%
int totalSeats = 0;
List<String> bookedSeats = new ArrayList<String>();

String flightIdStr = request.getParameter("flightId");

if(flightIdStr != null){

    int flightId = Integer.parseInt(flightIdStr);

    try{
        Connection con = Database.getConnection();

        // TOTAL SEATS
        PreparedStatement ps1 = con.prepareStatement(
        "SELECT SeatsCapacity FROM flights WHERE flightId=?");
        ps1.setInt(1, flightId);
        ResultSet rs1 = ps1.executeQuery();

        if(rs1.next()){
            totalSeats = rs1.getInt("SeatsCapacity");
        }

        // BOOKED SEATS (ONLY CONFIRMED)
        PreparedStatement ps2 = con.prepareStatement(
        "SELECT seats FROM bookings WHERE flight_id=? AND Status='Confirmed'");
        ps2.setInt(1, flightId);
        ResultSet rs2 = ps2.executeQuery();

        while(rs2.next()){
            String s = rs2.getString("seats");
            if(s != null){
                String[] arr = s.split(",");
                for(String seat : arr){
                    bookedSeats.add(seat.trim());
                }
            }
        }

    }catch(Exception e){
        e.printStackTrace();
    }
}

// SEAT GRID
char row = 'A';
int col = 1;

for(int i=1; i<=totalSeats; i++){

    String seat = row + "" + col;

    String css = "seat";
    if(bookedSeats.contains(seat)){
        css += " booked";
    }
%>

<div class="<%=css%>" onclick="toggleSeat(this)"><%=seat%></div>

<%
    col++;
    if(col > 4){
        col = 1;
        row++;
%><br/><% }
}
%>

<form method="post">
<input type="hidden" name="flightId" value="<%=request.getParameter("flightId")%>">
<input type="hidden" name="flight_name" value="<%=request.getParameter("flight_name")%>">
<input type="hidden" name="source" value="<%=request.getParameter("source")%>">
<input type="hidden" name="destination" value="<%=request.getParameter("destination")%>">
<input type="hidden" name="departure" value="<%=request.getParameter("departure")%>">
<input type="hidden" name="arrival" value="<%=request.getParameter("arrival")%>">
<input type="hidden" name="cost" value="<%=request.getParameter("cost")%>">
<input type="hidden" name="date" value="<%=request.getParameter("date")%>">

<input type="hidden" name="selectedSeats" id="selectedSeats">

<br>
<button type="submit">Proceed to Payment</button>
</form>
<div class="btn-container">
            <a href="adminhome.jsp" class="btn">Back</a>
        </div>

</div>

<%
String selectedSeatsStr = request.getParameter("selectedSeats");

if(selectedSeatsStr != null && !selectedSeatsStr.isEmpty()){

    String flightName = request.getParameter("flight_name");
    String costStr = request.getParameter("cost");

    int tickets = selectedSeatsStr.split(",").length;
    int totalCost = Integer.parseInt(costStr) * tickets;

    session.setAttribute("flightName", flightName);
    session.setAttribute("tickets", tickets);
    session.setAttribute("cost", totalCost);
    session.setAttribute("selectedSeats", selectedSeatsStr);
    session.setAttribute("flightId", request.getParameter("flightId"));

    // IMPORTANT FIX
    session.setAttribute("source", request.getParameter("source"));
    session.setAttribute("destination", request.getParameter("destination"));
    session.setAttribute("departure", request.getParameter("departure"));
    session.setAttribute("arrival", request.getParameter("arrival"));
    session.setAttribute("date", request.getParameter("date"));

    response.sendRedirect("bookingConfirmation.jsp");
}
%>

</body>
</html> --%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="com.Dao.Database" %>

<!DOCTYPE html>
<html>
<head>
<title>Select Seats</title>

<style>

/* Reset */
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

/* Background (FULL SAME STYLE AS OTHER PAGES) */
body{
    min-height:100vh;
    background:url('Images/plane1.jpg') no-repeat center/cover fixed;
    color:white;
}

/* Dark Overlay */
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

/* Container */
.container{
    margin-top:50px;
}

/* Seat Grid Center */
.seat-container{
    display:flex;
    justify-content:center;
    margin-top:25px;
}

/* Grid Layout */
.seat-grid{
    display:grid;
    grid-template-columns: repeat(4, 70px);
    gap:12px;
}

/* Seat */
.seat{
    padding:12px;
    border-radius:8px;
    cursor:pointer;
    background:#28a745;
    font-weight:bold;
    transition:0.3s;
}

.seat:hover{
    transform:scale(1.1);
}

/* Selected */
.seat.selected{
    background:#ffc107;
    color:black;
}

/* Booked */
.seat.booked{
    background:#dc3545;
    cursor:not-allowed;
}

/* Button */
button{
    margin-top:25px;
    padding:12px 25px;
    background:linear-gradient(135deg,#00c6ff,#0072ff);
    border:none;
    color:white;
    border-radius:8px;
    cursor:pointer;
    font-size:15px;
}

/* Back Button */
.btn-container{
    margin-top:20px;
}

.btn{
    text-decoration:none;
    background:#6c757d;
    color:white;
    padding:10px 20px;
    border-radius:6px;
}

</style>

<script>

let selectedSeats = [];

function toggleSeat(seat){

    if(seat.classList.contains("booked")) return;

    let seatNo = seat.innerText;

    if(seat.classList.contains("selected")){
        seat.classList.remove("selected");
        selectedSeats = selectedSeats.filter(s => s !== seatNo);
    }else{
        seat.classList.add("selected");
        selectedSeats.push(seatNo);
    }

    document.getElementById("selectedSeats").value = selectedSeats.join(",");
}

</script>

</head>

<body>

<div class="container">

<h2>Select Your Seats</h2>

<%
int totalSeats = 0;
List<String> bookedSeats = new ArrayList<String>();

String flightIdStr = request.getParameter("flightId");

if(flightIdStr != null){

    int flightId = Integer.parseInt(flightIdStr);

    try{
        Connection con = Database.getConnection();

        /* TOTAL SEATS */
        PreparedStatement ps1 = con.prepareStatement(
        "SELECT SeatsCapacity FROM flights WHERE flightId=?");
        ps1.setInt(1, flightId);
        ResultSet rs1 = ps1.executeQuery();

        if(rs1.next()){
            totalSeats = rs1.getInt("SeatsCapacity");
        }

        /* BOOKED SEATS (ONLY CONFIRMED) */
        PreparedStatement ps2 = con.prepareStatement(
        "SELECT seats FROM bookings WHERE flight_id=? AND Status='Confirmed'");
        ps2.setInt(1, flightId);
        ResultSet rs2 = ps2.executeQuery();

        while(rs2.next()){
            String s = rs2.getString("seats");
            if(s != null){
                String[] arr = s.split(",");
                for(String seat : arr){
                    bookedSeats.add(seat.trim());
                }
            }
        }

    }catch(Exception e){
        e.printStackTrace();
    }
}
%>

<!-- SEAT GRID -->
<div class="seat-container">
<div class="seat-grid">

<%
char row = 'A';
int col = 1;

for(int i=1; i<=totalSeats; i++){

    String seat = row + "" + col;

    String css = "seat";
    if(bookedSeats.contains(seat)){
        css += " booked";
    }
%>

<div class="<%=css%>" onclick="toggleSeat(this)">
    <%=seat%>
</div>

<%
    col++;
    if(col > 4){
        col = 1;
        row++;
    }
}
%>

</div>
</div>

<!-- FORM -->
<form method="post">

<input type="hidden" name="flightId" value="<%=request.getParameter("flightId")%>">
<input type="hidden" name="flight_name" value="<%=request.getParameter("flight_name")%>">
<input type="hidden" name="source" value="<%=request.getParameter("source")%>">
<input type="hidden" name="destination" value="<%=request.getParameter("destination")%>">
<input type="hidden" name="departure" value="<%=request.getParameter("departure")%>">
<input type="hidden" name="arrival" value="<%=request.getParameter("arrival")%>">
<input type="hidden" name="cost" value="<%=request.getParameter("cost")%>">
<input type="hidden" name="date" value="<%=request.getParameter("date")%>">

<input type="hidden" name="selectedSeats" id="selectedSeats">

<br>
<center><button type="submit">Proceed to Payment</button></center>

</form>

<div class="btn-container" align="center">
    <a href="adminhome.jsp" class="btn">Back</a>
</div>

</div>

<%
/* AFTER SUBMIT */

String selectedSeatsStr = request.getParameter("selectedSeats");

if(selectedSeatsStr != null && !selectedSeatsStr.isEmpty()){

    String flightName = request.getParameter("flight_name");
    String costStr = request.getParameter("cost");

    int tickets = selectedSeatsStr.split(",").length;
    int totalCost = Integer.parseInt(costStr) * tickets;

    session.setAttribute("flightName", flightName);
    session.setAttribute("tickets", tickets);
    session.setAttribute("cost", totalCost);
    session.setAttribute("selectedSeats", selectedSeatsStr);
    session.setAttribute("flightId", request.getParameter("flightId"));

    session.setAttribute("source", request.getParameter("source"));
    session.setAttribute("destination", request.getParameter("destination"));
    session.setAttribute("departure", request.getParameter("departure"));
    session.setAttribute("arrival", request.getParameter("arrival"));
    session.setAttribute("date", request.getParameter("date"));

    response.sendRedirect("bookingConfirmation.jsp");
}
%>

</body>
</html>