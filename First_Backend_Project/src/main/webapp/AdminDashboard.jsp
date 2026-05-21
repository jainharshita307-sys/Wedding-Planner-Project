<%@page import="java.sql.*"%>


<%
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con =
DriverManager.getConnection(
"jdbc:mysql://localhost:3306/weddingplanner",
"root",
"root"
);

/* TOTAL USERS */

PreparedStatement ps1 =
con.prepareStatement(
"select count(*) from users");

ResultSet rs1 = ps1.executeQuery();

int totalUsers = 0;

if(rs1.next()){

totalUsers = rs1.getInt(1);

}

/* TOTAL BOOKINGS */

PreparedStatement ps2 =
con.prepareStatement(
"select count(*) from bookings");

ResultSet rs2 = ps2.executeQuery();

int totalBookings = 0;

if(rs2.next()){

totalBookings = rs2.getInt(1);

}

/* TOTAL ENQUIRIES */

PreparedStatement ps3 =
con.prepareStatement(
"select count(*) from contact_enquiry");

ResultSet rs3 = ps3.executeQuery();

int totalEnquiry = 0;

if(rs3.next()){

totalEnquiry = rs3.getInt(1);

}
%>


<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Wedding Admin Dashboard</title>

<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Poppins,sans-serif;
}

body{
background:#fff7fa;
}

/* SIDEBAR */

.sidebar{

width:260px;
height:100vh;
position:fixed;
background:linear-gradient(to bottom,#d63384,#ff758c);
padding-top:30px;
color:white;
overflow:auto;

}

.sidebar h2{

text-align:center;
margin-bottom:40px;
font-weight:bold;

}

.sidebar a{

display:block;
padding:15px 25px;
color:white;
text-decoration:none;
font-size:17px;
transition:0.3s;

}

.sidebar a:hover{

background:rgba(255,255,255,0.2);
padding-left:35px;

}

/* MAIN */

.main-content{

margin-left:260px;
padding:40px;

}

.dashboard-title{

font-size:38px;
font-weight:bold;
color:#d63384;
margin-bottom:30px;

}

.card-box{

border:none;
border-radius:25px;
padding:30px;
color:white;
box-shadow:0 5px 20px rgba(0,0,0,0.1);

}

.card1{
background:linear-gradient(to right,#ff758c,#ff7eb3);
}

.card2{
background:linear-gradient(to right,#6a11cb,#2575fc);
}

.card3{
background:linear-gradient(to right,#11998e,#38ef7d);
}

.card-box i{

font-size:40px;
margin-bottom:15px;

}

.card-box h3{

font-size:32px;
font-weight:bold;

}

.table-box{

background:white;
padding:25px;
border-radius:20px;
margin-top:40px;
box-shadow:0 5px 15px rgba(0,0,0,0.1);

}

.table-title{

color:#d63384;
font-weight:bold;
margin-bottom:20px;

}

.btn-delete{

background:#dc3545;
color:white;
border:none;
padding:6px 12px;
border-radius:8px;

}

.btn-add{

background:#d63384;
color:white;
border:none;
padding:10px 20px;
border-radius:10px;
margin-bottom:20px;
display:inline-block;

}

</style>

</head>

<body>

<!-- SIDEBAR -->

<div class="sidebar">

<h2>

<i class="fa-solid fa-heart"></i>

Wedding Admin

</h2>

<a href="#">
<i class="fa fa-chart-line"></i>
Dashboard
</a>

<a href="#bookingSection">
<i class="fa fa-calendar-check"></i>
Bookings
</a>

<a href="#serviceSection">

<i class="fa fa-ring"></i>

Services

</a>
<a href="#enquirySection">
<i class="fa fa-envelope"></i>
Contact Enquiries
</a>

<a href="#userSection">
<i class="fa fa-users"></i>
Users
</a>

<a href="LogoutServlet">
<i class="fa fa-sign-out-alt"></i>
Logout
</a>

</div>

<!-- MAIN CONTENT -->

<div class="main-content">

<h1 class="dashboard-title">

Welcome Admin 

</h1>

<!-- CARDS -->

<div class="row g-4">

<div class="col-md-4">

<div class="card-box card1">

<i class="fa fa-calendar-check"></i>

<h3><%=totalBookings%></h3>

<p>Total Bookings</p>

</div>

</div>

<div class="col-md-4">

<div class="card-box card2">

<i class="fa fa-users"></i>

<h3><%=totalUsers%></h3>

<p>Total Users</p>

</div>

</div>

<div class="col-md-4">

<div class="card-box card1">

<i class="fa fa-ring"></i>

<%

PreparedStatement serviceCountPs =
con.prepareStatement(

"select count(*) from services"

);

ResultSet serviceCountRs =
serviceCountPs.executeQuery();

int totalServices = 0;

if(serviceCountRs.next()){

totalServices =
serviceCountRs.getInt(1);

}

%>

<h3><%=totalServices%></h3>

<p>Total Services</p>

</div>

</div>

<div class="col-md-4">

<div class="card-box card3">

<i class="fa fa-envelope"></i>

<h3><%=totalEnquiry%></h3>

<p>Contact Enquiries</p>

</div>

</div>

</div>

<!-- USERS TABLE -->

<div class="table-box" id="userSection">

<h3 class="table-title">

Users Data

</h3>

<a href="Register.jsp"
class="btn-add text-decoration-none d-inline-block mb-3">

Add User

</a>
<table class="table table-bordered table-hover">

<tr class="table-dark">

<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Action</th>

</tr>

<%

PreparedStatement userPs =
con.prepareStatement(
"select * from users");

ResultSet userRs =
userPs.executeQuery();

int count = 1;
while(userRs.next()){

%>

<tr>

<td><%=count++%></td>

<td><%=userRs.getString("name")%></td>

<td><%=userRs.getString("email")%></td>

<td>

<a href="DeleteUserServlet?id=<%=userRs.getInt("id")%>"
class="btn-delete text-decoration-none">

Delete

</a>

</td>

</tr>

<%
}
%>

</table>

</div>

<!-- BOOKINGS TABLE -->

<div class="table-box"
id="bookingSection">

<h3 class="table-title">

<i class="fa fa-calendar-check"></i>

Bookings Data

</h3>

<div class="table-responsive">

<table class="table table-bordered table-hover align-middle bg-white">

<tr class="table-dark text-center">

<th>No</th>
<th>Customer</th>
<th>Phone</th>
<th>Email</th>
<th>Service</th>
<th>Total Price</th>
<th>Event Type</th>
<th>Booking Date</th>
<th>Payment</th>
<th>Location</th>
<th>Action</th>

</tr>

<%

PreparedStatement bookingPs =
con.prepareStatement(

"select * from bookings"

);

ResultSet bookingRs =
bookingPs.executeQuery();

int bookingCount = 1;

while(bookingRs.next()){

%>

<tr>

<td class="text-center">

<%=bookingCount++%>

</td>

<td>

<%=bookingRs.getString(
"customer_name")%>

</td>

<td>

<%=bookingRs.getString(
"phone")%>

</td>

<td>

<%=bookingRs.getString(
"email")%>

</td>

<td>

<%=bookingRs.getString(
"service_name")%>

</td>

<td>

&#8377;<%= (int)bookingRs.getDouble("total_price") %>

</td>

<td>

<%=bookingRs.getString(
"event_type")%>

</td>

<td>

<%=bookingRs.getDate(
"booking_date")%>

</td>

<td>

<%=bookingRs.getString(
"payment_method")%>

</td>

<td>

<%=bookingRs.getString(
"event_location")%>

</td>

<td class="text-center">

<a href="DeleteBookingServlet?id=<%=bookingRs.getInt("id")%>"

class="btn btn-danger btn-sm"

onclick="return confirm('Delete this booking?')">

<i class="fa fa-trash"></i>

Delete

</a>

</td>

</tr>

<%

}

%>

</table>

</div>

</div>




<!-- SERVICES TABLE -->

<div class="table-box" id="serviceSection">

<h3 class="table-title">

<i class="fa fa-ring"></i>

Services Data

</h3>

<a href="AddService.jsp"
class="btn-add text-decoration-none d-inline-block mb-3">

Add Service

</a>

<div class="table-responsive">

<table class="table table-bordered table-hover">

<tr class="table-dark text-center">

<th>ID</th>
<th>Image</th>
<th>Service Name</th>
<th>Price</th>
<th>Action</th>

</tr>

<%

PreparedStatement servicePs =
con.prepareStatement(

"select * from services"

);

ResultSet serviceRs =
servicePs.executeQuery();

int serviceCount = 1;

while(serviceRs.next()){

%>

<tr>

<td class="text-center">

<%=serviceCount++%>

</td>

<td class="text-center">

<img src="<%=serviceRs.getString("image")%>"
width="120"
height="80"
style="object-fit:cover;border-radius:10px;">

</td>

<td>

<%=serviceRs.getString("service_name")%>

</td>

<td>

&#8377;<%= (int)serviceRs.getDouble("price") %>

</td>

<td class="text-center">

<a href="DeleteServiceServlet?id=<%=serviceRs.getInt("id")%>"
class="btn-delete text-decoration-none"
onclick="return confirm('Delete this service?')">

Delete

</a>

</td>

</tr>

<%

}

%>

</table>

</div>

</div>


<!-- CONTACT ENQUIRY -->

<div class="table-box" id="enquirySection">

<h3 class="table-title">

Contact Enquiries

</h3>

<table class="table table-bordered table-hover">

<tr class="table-dark">

<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Phone</th>
<th>Event</th>
<th>Action</th>

</tr>

<%

PreparedStatement enquiryPs =
con.prepareStatement(
"select * from contact_enquiry");

ResultSet enquiryRs =
enquiryPs.executeQuery();

int enquiryCount = 1;
while(enquiryRs.next()){

%>

<tr>

<td><%=enquiryCount++%></td>

<td><%=enquiryRs.getString("name")%></td>

<td><%=enquiryRs.getString("email")%></td>

<td><%=enquiryRs.getString("phone")%></td>

<td><%=enquiryRs.getString("eventType")%></td>

<td>

<a href="DeleteEnquiryServlet?id=<%=enquiryRs.getInt("id")%>"
class="btn-delete text-decoration-none">

Delete

</a>

</td>

</tr>

<%
}
%>

</table>

</div>

</div>

</body>

</html>