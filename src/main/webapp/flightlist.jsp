<%@page import="com.Dao.Database"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Flight Details</title>

<style>
/* SAME UI (UNCHANGED) */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

body {
    min-height: 100vh;
    background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
                url('Images/plane.jpg');
    background-size: cover;
    background-position: center;
    color: white;
}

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

.main {
    margin-top: 100px;
    padding: 20px;
}

.table-container {
    width: 90%;
    margin: auto;
    padding: 25px;
    border-radius: 15px;
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(12px);
    box-shadow: 0 8px 32px rgba(0,0,0,0.3);
}

h2 {
    text-align: center;
    margin-bottom: 20px;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th, td {
    padding: 14px;
    text-align: center;
}

th {
    background: rgba(0,123,255,0.7);
}

td {
    background: rgba(255,255,255,0.1);
}

tr:hover td {
    background: rgba(255,255,255,0.2);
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

</head>

<body>

<div class="navbar">
    <h2>Airline Reservation System</h2>
    <a href="Admin.jsp" class="logout">Logout</a>
</div>

<div class="main">
    <div class="table-container">
        <h2>Available Flight Details</h2>

        <table>
            <thead>
                <tr>
                    <th>Flight ID</th>
                    <th>Flight Name</th>
                    <th>From</th>
                    <th>To</th>
                    <th>Departure</th>
                    <th>Arrival</th>
                </tr>
            </thead>

            <tbody>

            <%
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            try{
                con = Database.getConnection();
                ps = con.prepareStatement("SELECT * FROM flights");
                rs = ps.executeQuery();

                while(rs.next()){
            %>

                <tr>
                    <td><%= rs.getInt("flightId") %></td>
                    <td><%= rs.getString("flight_name") %></td>
                    <td><%= rs.getString("source") %></td>
                    <td><%= rs.getString("destination") %></td>
                    <td><%= rs.getString("departure") %></td>
                    <td><%= rs.getString("arrival") %></td>
                </tr>

            <%
                }
            } catch(Exception e){
                out.println("<tr><td colspan='6'>Error loading flights</td></tr>");
            } finally{
                try{ if(rs!=null) rs.close(); }catch(Exception e){}
                try{ if(ps!=null) ps.close(); }catch(Exception e){}
                try{ if(con!=null) con.close(); }catch(Exception e){}
            }
            %>

            </tbody>
        </table>

        <div class="btn-container">
            <a href="adminhome.jsp" class="btn">Back</a>
        </div>

    </div>
</div>

</body>
</html>