<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dream Wedding Planner</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

    <link rel="stylesheet" href="style.css">
    
</head>

<body>

<!-- ================= NAVBAR ================= -->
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

<!-- ================= HERO ================= -->
<section class="hero-main-wrapper hero-bg-section">

    <div class="hero-overlay"></div>

    <div class="hero-content text-center">
        <p class="hero-brand-title">DREAM WEDDINGS.</p>

        <h1>
            Plan Your Perfect<br>
            Wedding Day<br>
            With Us
        </h1>

        <button onclick="window.location.href='<%=request.getContextPath()%>/BookNow.jsp'"
         class="hero-btn">Book Now</button>
    </div>

</section>

<!-- ================= CHAT ================= -->

<!-- ================= TAGLINE ================= -->
<div class="tailor-strip-section">
    <p>WE CREATE MEMORABLE WEDDINGS WITH LOVE & PERFECTION</p>
</div>

<!-- ================= IMAGE SPLIT ================= -->
<div class="image-split-wrapper">
    <div class="row g-0">

        <div class="col-md-6 split-box">
            <img src="./Image/illustration/Weddingdecoration1.avif" class="img-fluid">
            <button onclick="window.location.href='<%=request.getContextPath()%>/Service.jsp'" class="split-btn">Our Story</button>
        </div>

        <div class="col-md-6 split-box">
            <img src="./Image/illustration/WeddingStage1.avif" class="img-fluid">
            <button onclick="window.location.href='<%=request.getContextPath()%>/Contact.jsp'" class="split-btn">Contact Us</button>
        </div>

    </div>
</div>

<!-- ================= SERVICES ================= -->
<section class="cakeSectionWrapper">
  <div class="cakeFlexContainer">

    <div class="cakeTextBlock">
      <h1 class="cakeMainHeading">
        WE PLAN YOUR <span class="cakeHighlightWord">DREAM</span><br />
        WEDDING EVENTS
      </h1>

      <p>
        From decoration to catering, photography to entertainment — we manage everything to make your wedding unforgettable.
      </p>
    </div>

    <div class="cakeImageBox">
      <img src="./Image/illustration/Weddingservices1.avif" class="img-fluid cakeImage">
    </div>

  </div>
</section>



<!-- ================= FOOTER ================= -->
<footer class="footer-section">
    <p>© 2026 Dream Wedding Planner</p>
</footer>

<script src="js/script.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>