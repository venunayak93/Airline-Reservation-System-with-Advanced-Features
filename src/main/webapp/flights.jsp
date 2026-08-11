<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Flight</title>

<!-- Icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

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
    height:100vh;
    background:
        linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
        url('Images/plane.jpg');
    background-size:cover;
    background-position:center;
    color:white;
}

/* Navbar */
.navbar{
    width:100%;
    padding:15px 40px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    background:rgba(255,255,255,0.1);
    backdrop-filter:blur(10px);
}

.navbar h2{
    font-weight:500;
}

.logout{
    text-decoration:none;
    background:rgba(220,53,69,0.8);
    padding:8px 18px;
    border-radius:8px;
    color:white;
    transition:0.3s;
}

.logout:hover{
    background:rgba(176,42,55,1);
    transform:scale(1.05);
}

/* Center Wrapper */
.wrapper{
    display:flex;
    justify-content:center;
    align-items:center;
    height:calc(100vh - 70px);
}

/* Card */
.container{
    width:450px;
    padding:30px;
    border-radius:20px;
    background:rgba(255,255,255,0.1);
    backdrop-filter:blur(15px);
    box-shadow:0 10px 40px rgba(0,0,0,0.5);
    border:1px solid rgba(255,255,255,0.2);
}

/* Title */
h2{
    text-align:center;
    margin-bottom:20px;
}

/* Labels */
label{
    font-size:13px;
    opacity:0.8;
}

/* Inputs */
.input-group{
    margin-bottom:15px;
}

.input-group i{
    margin-right:8px;
    color:#00c6ff;
}

input{
    width:100%;
    padding:11px;
    margin-top:6px;
    border:none;
    border-radius:10px;
    outline:none;
    background:rgba(255,255,255,0.2);
    color:white;
    transition:0.3s;
}

input::placeholder{
    color:#ddd;
}

input:focus{
    background:rgba(255,255,255,0.3);
}

/* Row */
.row{
    display:flex;
    gap:10px;
}

.row .input-group{
    flex:1;
}

/* Button */
button{
    width:100%;
    padding:12px;
    border:none;
    border-radius:10px;
    background:linear-gradient(135deg,#00c6ff,#0072ff);
    color:white;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

button:hover{
    transform:scale(1.05);
}

/* Back Button */
.btn-container{
    text-align:center;
    margin-top:15px;
}

.btn{
    text-decoration:none;
    background:#6c757d;
    color:white;
    padding:10px 20px;
    border-radius:6px;
}

</style>

</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <h2><i class="fas fa-plane"></i> Airline Admin Panel</h2>
    <a href="Admin.jsp" class="logout">Logout</a>
</div>

<!-- Center -->
<div class="wrapper">

<div class="container">

<h2><i class="fas fa-plane-departure"></i> Add Flight</h2>

<form action="AddFlightServlet" method="post">

<div class="input-group">
<label><i class="fas fa-plane"></i> Flight Name</label>
<input type="text" name="flightName" placeholder="Enter flight name" required>
</div>

<div class="input-group">
<label><i class="fas fa-map-marker-alt"></i> From</label>
<input type="text" name="source" placeholder="Departure city" required>
</div>

<div class="input-group">
<label><i class="fas fa-location-arrow"></i> To</label>
<input type="text" name="destination" placeholder="Destination city" required>
</div>

<div class="row">
    <div class="input-group">
        <label><i class="fas fa-clock"></i> Departure</label>
        <input type="time" name="departure" id="departure" required>
    </div>

    <div class="input-group">
        <label><i class="fas fa-clock"></i> Arrival</label>
        <input type="time" name="arrival" id="arrival" required>
    </div>
</div>

<div class="input-group">
<label><i class="fas fa-calendar"></i> Flight Date</label>
<input type="date" name="flightDate" id="flightDate" required>
</div>

<div class="input-group">
<label><i class="fas fa-chair"></i> Total Seats</label>
<input type="number" name="seats" placeholder="Enter seat capacity" required>
</div>

<div class="input-group">
<label><i class="fas fa-rupee-sign"></i> Cost</label>
<input type="number" name="cost" placeholder="Enter ticket price" required>
</div>

<button type="submit"><i class="fas fa-plus-circle"></i> Add Flight</button>

</form>

<div class="btn-container">
    <a href="adminhome.jsp" class="btn">Back</a>
</div>

</div>
</div>

<script>

// Disable past dates
let today = new Date().toISOString().split("T")[0];
document.getElementById("flightDate").setAttribute("min", today);

// Disable past time if today selected
document.getElementById("flightDate").addEventListener("change", function(){

    let selectedDate = this.value;
    let now = new Date();

    let currentDate = now.toISOString().split("T")[0];
    let currentTime = now.toTimeString().slice(0,5);

    let departureInput = document.getElementById("departure");

    if(selectedDate === currentDate){
        departureInput.min = currentTime;
    }else{
        departureInput.removeAttribute("min");
    }

});

</script>

</body>
</html>