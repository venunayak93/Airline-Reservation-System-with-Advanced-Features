package com.controller;

import java.io.IOException;
import java.sql.Connection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Dao.Database;
import java.sql.PreparedStatement;

/**
 * Servlet implementation class LockSeatsServlet
 *
 * @author Venu
 */
@WebServlet("/LockSeatsServlet")
public class LockSeatsServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {

        String seats = request.getParameter("seats");
        int flightId = Integer.parseInt(request.getParameter("flightId"));
        String passenger = (String) request.getSession().getAttribute("passenger");

        try{
            Connection con = Database.getConnection();

            String[] seatArr = seats.split(",");

            for(String s : seatArr){
                PreparedStatement ps = con.prepareStatement(
                "INSERT INTO seat_booking(flight_id, seat_no, passenger_id, status) VALUES(?,?,?,?)");

                ps.setInt(1, flightId);
                ps.setString(2, s);
                ps.setString(3, passenger);
                ps.setString(4, "LOCKED");

                ps.executeUpdate();
            }

            request.getSession().setAttribute("selectedSeats", seats);

            response.sendRedirect("bookingConfirmation.jsp");

        }catch(Exception e){
            e.printStackTrace();
        }
    }
}
