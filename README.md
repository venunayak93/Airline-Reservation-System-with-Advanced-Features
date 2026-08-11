# Airline Reservation System with Advanced Features

A web-based Java flight booking system that lets passengers search, book, and manage
domestic and international flights, with an admin panel for managing flight schedules,
seats, and pricing.

> Mini Project — B.Tech Information Technology, Guru Nanak Institute of Technology (2025-26)
> Author: Banoth Venu (23831A1212) | Guide: Mr. A. Rajkumar

## Features

- Passenger registration and login
- Search flights by source, destination, and date
- Real-time seat availability and seat selection
- Ticket booking with payment confirmation
- Ticket cancellation (with a 1-hour-before-departure cutoff)
- Admin login, add new flights, view flight list and bookings

## Tech Stack

- **Backend:** Java Servlets, JSP
- **Database:** MySQL
- **Server:** Apache Tomcat
- **Frontend:** HTML, CSS, JSP

## Project Structure

```
src/main/java/com/controller   -> Servlets (Admin, Passenger, BookFlight, FlightAdd, etc.)
src/main/java/com/Dao          -> Database connection class
src/main/webapp                -> JSP pages, HTML, images, WEB-INF (web.xml, libs)
schema.sql                     -> MySQL schema + sample data
```

## Setup

1. **Database**
   - Create a MySQL database and import the schema:
     ```
     mysql -u root -p < schema.sql
     ```
   - This creates the `mjwb04` database with `flights`, `passenger`, `bookings`,
     and `seat_booking` tables (with some sample rows for testing).

2. **Database connection**
   - Update the credentials in `src/main/java/com/Dao/Database.java` to match your
     local MySQL setup:
     ```java
     DriverManager.getConnection("jdbc:mysql://localhost:3306/mjwb04", "<user>", "<password>");
     ```

3. **Deploy**
   - Import the project into Eclipse (or your IDE of choice) as a Dynamic Web Project.
   - Required libraries are bundled in `src/main/webapp/WEB-INF/lib`
     (JSP API, Servlet API, MySQL Connector/J).
   - Deploy to Apache Tomcat and start the server.
   - Open `http://localhost:8080/<context-path>/` in your browser.

## Default Login

- **Admin:** `admin@gmail.com` / `admin`
- **Sample passenger:** `venu@example.com` / `test1234` (from the sample data in `schema.sql`)

> ⚠️ These are placeholder credentials for local testing only — change them before
> deploying anywhere public.

## Known Limitations / Future Work

- Passwords are currently stored in plain text; hashing (e.g. bcrypt) should be added.
- Admin credentials are hardcoded in the servlet rather than stored in the database.
- No real payment gateway integration — `processPayment.jsp` simulates payment.

See the full project report for more background, UML diagrams, and literature survey.

## License

This project was built for academic purposes as part of a B.Tech mini project.
