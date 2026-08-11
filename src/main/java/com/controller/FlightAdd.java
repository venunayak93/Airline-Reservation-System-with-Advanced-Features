package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.time.LocalDate;
import java.time.LocalTime;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.Dao.Database;

/**
 * Servlet implementation class FlightAdd
 *
 * @author Venu
 */
@WebServlet("/AddFlightServlet")
public class FlightAdd extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String flightName = request.getParameter("flightName");
            String source = request.getParameter("source");
            String destination = request.getParameter("destination");
            String departure = request.getParameter("departure");
            String arrival = request.getParameter("arrival");
            String date = request.getParameter("flightDate");

            int seats = Integer.parseInt(request.getParameter("seats"));
            int cost = Integer.parseInt(request.getParameter("cost"));

            /* ✅ DATE + TIME VALIDATION */
            LocalDate today = LocalDate.now();
            LocalTime nowTime = LocalTime.now();

            LocalDate flightDate = LocalDate.parse(date);
            LocalTime departureTime = LocalTime.parse(departure);

            // ❌ Block past date
            if (flightDate.isBefore(today)) {
                response.getWriter().println("❌ Cannot add past date flight");
                return;
            }

            // ❌ Block past time (only if today)
            if (flightDate.equals(today) && departureTime.isBefore(nowTime)) {
                response.getWriter().println("❌ Cannot add past time for today");
                return;
            }

            Connection con = Database.getConnection();

            int flightId = (int)(Math.random() * 100000);

            String sql = "INSERT INTO flights(flightId, flight_name, source, destination, departure, arrival, flight_date, SeatsCapacity, Available_seats, Seat_cost) VALUES(?,?,?,?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, flightId);
            ps.setString(2, flightName);
            ps.setString(3, source);
            ps.setString(4, destination);
            ps.setString(5, departure);
            ps.setString(6, arrival);
            ps.setDate(7, java.sql.Date.valueOf(date));
            ps.setInt(8, seats);
            ps.setInt(9, seats);
            ps.setInt(10, cost);

            int i = ps.executeUpdate();

            if (i > 0) {
                response.sendRedirect("flightlist.jsp");
            } else {
                response.getWriter().println("Insert failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}