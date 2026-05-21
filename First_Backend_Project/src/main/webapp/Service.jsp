<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>




<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
    <title>Dream Wedding Planner</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="preconnect" href="https://fonts.googleapis.com">

    <link rel="stylesheet" href="style.css">

<style>



body{
background: linear-gradient(to right, #fffaf7, #d68ca0);
font-family:'Poppins',sans-serif;
padding-top:50px;
}

.title{
font-size:50px;
font-weight:700;
text-align:center;
margin-bottom:10px;
color:#d63384;
}

.subtitle{
text-align:center;
margin-bottom:50px;
color:gray;
}

.service-card{
background:white;
border-radius:25px;
overflow:hidden;
box-shadow:0 10px 30px rgba(0,0,0,0.08);
transition:0.4s;
height:100%;
}

.service-card:hover{
transform:translateY(-10px);
}

.service-img{
height:240px;
width:100%;
object-fit:cover;
}

.service-content{
padding:20px;
text-align:center;
}

.service-title{
font-size:22px;
font-weight:600;
}

.service-price{
font-size:28px;
font-weight:bold;
color:#e91e63;
margin:15px 0;
}

.cart-btn{
background:linear-gradient(45deg,#ff4d6d,#ff758f);
border:none;
color:white;
width:100%;
padding:12px;
border-radius:50px;
font-weight:600;
transition:0.3s;
}

.cart-btn:hover{
transform:scale(1.05);
}

</style>

</head>
<body>

<nav class="navbar navbar-expand-lg bg-white fixed-top navbar-main-section">
    <div class="container-fluid px-5">

        <a class="navbar-brand fw-bold">Wedding Planner</a>

        <div class="collapse navbar-collapse justify-content-center">
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link active" href="./index.jsp"><i class="fa fa-home"></i> Home</a></li>
                <li class="nav-item"><a class="nav-link" href="./About.jsp"><i class="fa fa-user"></i> About</a></li>
                <li class="nav-item"><a class="nav-link" href="./Service.jsp"><i class="fa fa-ring"></i> Services</a></li>
                <li class="nav-item"><a class="nav-link" href="./BookNow.jsp"><i class="fa fa-calendar"></i> Book Now</a></li>
                <li class="nav-item"><a class="nav-link" href="./Contact.jsp"><i class="fa fa-phone"></i> Contact</a></li>
            </ul>
        </div>

        <div class="d-flex gap-2">

<%
if(session.getAttribute("user")==null){
%>

    <!-- Login Button -->

    <button onclick="window.location.href='<%=request.getContextPath()%>/Login.jsp'"
    class="btn btn-login">

        <i class="fa fa-sign-in-alt"></i>
        Login

    </button>

<%
}else{
%>

    <!-- Logout Button -->

    <button onclick="window.location.href='<%=request.getContextPath()%>/LogoutServlet'"
    class="btn btn-danger">

        <i class="fa fa-sign-out-alt"></i>
        Logout

    </button>

<%
}
%>

</div>
    </div>
</nav>

<div class="container py-5">

<h1 class="title">Our Wedding Services</h1>

<p class="subtitle">
Make your dream wedding unforgettable 💍
</p>

<div class="row g-4">

<%

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con =
DriverManager.getConnection(

"jdbc:mysql://localhost:3306/weddingplanner",

"root",

"root"

);

PreparedStatement ps =
con.prepareStatement(

"select * from services"

);

ResultSet rs =
ps.executeQuery();

while(rs.next()){

%>

<div class="col-md-3">

<div class="service-card">

<img src="<%=rs.getString("image")%>"
class="service-img">

<div class="service-content">

<h4 class="service-title">

<%=rs.getString("service_name")%>

</h4>

<div class="service-price">

&#8377;<%= (int)rs.getDouble("price") %>

</div>

<form action="AddToCart.jsp" method="post">

<input type="hidden"
name="serviceName"
value="<%=rs.getString("service_name")%>">

<input type="hidden"
name="servicePrice"
value="<%=rs.getDouble("price")%>">

<button class="cart-btn">

Book Now

</button>

</form>

</div>

</div>

</div>

<%

}

con.close();

%>


</div>

</div>

</body>
</html>