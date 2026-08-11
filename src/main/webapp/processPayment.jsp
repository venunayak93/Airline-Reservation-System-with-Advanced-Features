<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.sql.*"%>
<%@page import="com.Dao.Database"%>

<%
String passenger = (String) session.getAttribute("passenger");

if (passenger == null) {
    response.sendRedirect("Plogin.html");
    return;
}

String cardNumber = request.getParameter("cardNumber");

Connection con = Database.getConnection();

PreparedStatement ps = con.prepareStatement(
"SELECT creditcard FROM passenger WHERE email=?");
ps.setString(1, passenger);

ResultSet rs = ps.executeQuery();

if (rs.next()) {

    String dbCard = rs.getString("creditcard");

    if (cardNumber.trim().equals(dbCard.trim())) {

        String flightId = (String) session.getAttribute("flightId");
        String flightName = (String) session.getAttribute("flightName");
        String source = (String) session.getAttribute("source");
        String destination = (String) session.getAttribute("destination");
        String departure = (String) session.getAttribute("departure");
        String arrival = (String) session.getAttribute("arrival");
        String dateStr = (String) session.getAttribute("date");
        String seats = (String) session.getAttribute("selectedSeats");

        int tickets = Integer.parseInt(session.getAttribute("tickets").toString());
        int cost = Integer.parseInt(session.getAttribute("cost").toString());

        java.sql.Date sqlDate;
        if (dateStr == null || dateStr.trim().equals("")) {
            sqlDate = new java.sql.Date(new java.util.Date().getTime());
        } else {
            try {
                sqlDate = java.sql.Date.valueOf(dateStr);
            } catch (Exception e) {
                sqlDate = new java.sql.Date(new java.util.Date().getTime());
            }
        }

        PreparedStatement insert = con.prepareStatement(
        "INSERT INTO bookings(flight_id, flight_name, source, destination, departure, arrival, cost, departure_date, passenger_id, tickets, seats, Status) VALUES(?,?,?,?,?,?,?,?,?,?,?,?)");

        insert.setInt(1, Integer.parseInt(flightId));
        insert.setString(2, flightName);
        insert.setString(3, source);
        insert.setString(4, destination);
        insert.setString(5, departure);
        insert.setString(6, arrival);
        insert.setDouble(7, cost);
        insert.setDate(8, sqlDate);
        insert.setString(9, passenger);
        insert.setInt(10, tickets);
        insert.setString(11, seats);
        insert.setString(12, "Confirmed");

        int i = insert.executeUpdate();

        if (i > 0) {

            // 🔻 REDUCE AVAILABLE SEATS
            PreparedStatement updateSeats = con.prepareStatement(
                "UPDATE flights SET Available_seats = Available_seats - ? WHERE flightId=? AND Available_seats >= ?");

            updateSeats.setInt(1, tickets);
            updateSeats.setInt(2, Integer.parseInt(flightId));
            updateSeats.setInt(3, tickets);

            int updated = updateSeats.executeUpdate();

            if (updated == 0) {
        %>
        <script>
        alert("❌ Not enough seats available");
        window.location="BookFlight.jsp";
        </script>
        <%
                return;
            }
%>

<h2 style="color:green;text-align:center;">
✅ Payment Successful! Ticket Confirmed
</h2>

<script>
setTimeout(function(){
    window.location="MyTicket.jsp";
},2000);
</script>

<%
        }

    } else {
%>
<script>alert("Invalid Card");window.location="bookingConfirmation.jsp";</script>
<%
    }

}
%>
