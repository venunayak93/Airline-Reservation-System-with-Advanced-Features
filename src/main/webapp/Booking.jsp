<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.net.URLEncoder" %>

<%
/* =========================
   SESSION VALIDATION
   ========================= */

String passenger = (String) session.getAttribute("passenger");

if(passenger == null){
    response.sendRedirect("Plogin.html");
    return;
}

/* =========================
   GET DATA FROM PREVIOUS PAGE
   ========================= */

String flightId = request.getParameter("flightId");
String flightName = request.getParameter("flight_name");
String source = request.getParameter("source");
String destination = request.getParameter("destination");
String departure = request.getParameter("departure");
String arrival = request.getParameter("arrival");
String cost = request.getParameter("cost");

/* =========================
   BASIC VALIDATION
   ========================= */

if(flightId == null || flightName == null || source == null || destination == null){
%>
<h3 style="color:red;text-align:center;">
❌ Missing flight details. Please search again.
</h3>
<%
    return;
}

/* =========================
   REDIRECT TO SELECT SEATS
   ========================= */

String url = "SelectSeats.jsp?" +
"flightId=" + URLEncoder.encode(flightId, "UTF-8") +
"&flight_name=" + URLEncoder.encode(flightName, "UTF-8") +
"&source=" + URLEncoder.encode(source, "UTF-8") +
"&destination=" + URLEncoder.encode(destination, "UTF-8") +
"&departure=" + URLEncoder.encode(departure != null ? departure : "", "UTF-8") +
"&arrival=" + URLEncoder.encode(arrival != null ? arrival : "", "UTF-8") +
"&cost=" + URLEncoder.encode(cost != null ? cost : "0", "UTF-8");

/* =========================
   REDIRECT
   ========================= */

response.sendRedirect(url);
%>