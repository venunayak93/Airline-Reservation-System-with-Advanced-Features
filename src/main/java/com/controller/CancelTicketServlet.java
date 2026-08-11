package com.controller;

import java.io.IOException;
import java.sql.*;
import java.text.SimpleDateFormat;
import java.util.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.Dao.Database;

/**
 * Servlet implementation class CancelTicketServlet
 *
 * @author Venu
 */
@WebServlet("/CancelTicketServlet")
public class CancelTicketServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Connection con = null;

        try {

            int bookingId = Integer.parseInt(request.getParameter("bookingId"));
            int flightId = Integer.parseInt(request.getParameter("flightId"));
            int tickets = Integer.parseInt(request.getParameter("tickets"));

            con = Database.getConnection();
            con.setAutoCommit(false);

            // ✅ CHECK BOOKING STATUS
            PreparedStatement check = con.prepareStatement(
                    "SELECT Status FROM bookings WHERE booking_id=?");
            check.setInt(1, bookingId);

            ResultSet rs = check.executeQuery();

            if(rs.next()){

                String status = rs.getString("Status");

                if("Cancelled".equalsIgnoreCase(status)){
                    response.sendRedirect("MyTicket.jsp");
                    return;
                }
            }

            // ✅ CHECK TIME CONDITION
            PreparedStatement timeCheck = con.prepareStatement(
                    "SELECT departure, flight_date FROM flights WHERE flightId=?");
            timeCheck.setInt(1, flightId);

            ResultSet rsTime = timeCheck.executeQuery();

            if(rsTime.next()){

                String depTime = rsTime.getString("departure");
                java.sql.Date fDate = rsTime.getDate("flight_date");

                String dateTimeStr = fDate + " " + depTime;

                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

                Date flightTime = sdf.parse(dateTimeStr);
                Date now = new Date();

                long diff = flightTime.getTime() - now.getTime();

                if(diff <= 3600000){
                    response.getWriter().println("❌ Cancellation not allowed within 1 hour");
                    return;
                }
            }

            // ✅ UPDATE STATUS
            PreparedStatement cancel = con.prepareStatement(
                    "UPDATE bookings SET Status='Cancelled' WHERE booking_id=?");
            cancel.setInt(1, bookingId);
            cancel.executeUpdate();

            // ✅ UPDATE SEATS SAFELY
            PreparedStatement updateSeats = con.prepareStatement(
                    "UPDATE flights SET Available_seats = LEAST(SeatsCapacity, Available_seats + ?) WHERE flightId=?");

            updateSeats.setInt(1, tickets);
            updateSeats.setInt(2, flightId);
            updateSeats.executeUpdate();

            con.commit();

        } catch (Exception e) {

            try{
                if(con != null) con.rollback();
            }catch(Exception ex){}

            e.printStackTrace();

        } finally {

            try{
                if(con != null) con.close();
            }catch(Exception e){}
        }

        response.sendRedirect("MyTicket.jsp");
    }
}