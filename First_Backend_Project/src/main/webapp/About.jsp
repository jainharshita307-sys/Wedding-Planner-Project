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
    <link rel="stylesheet" href="index.jsp">
    <link rel="stylesheet" href="About.jsp">
    <link rel="stylesheet" href="Service.jsp">
    <link rel="stylesheet" href="BookNow.jsp">
    <link rel="stylesheet" href="Contact.jsp">
</head>

<body>

<!-- NAVBAR -->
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

<section class="about-wedding-wrapper">
  <div class="container">

    <div class="row align-items-center">

      <!-- LEFT IMAGE -->
      <div class="col-lg-6 mb-4">
        <div class="about-wedding-image">
          <img src="./Image/illustration/WeddingEventPlanner1.avif" alt="Wedding Planner">
        </div>
      </div>

      <!-- RIGHT CONTENT -->
      <div class="col-lg-6">
        <div class="about-wedding-content">

          <h2>Creating Your Dream Wedding</h2>

          <div class="about-line"></div>

          <p class="about-subtitle">
            Elegant • Memorable • Stress-Free
          </p>

          <p>
            We are passionate wedding planners dedicated to designing unforgettable
            celebrations filled with love and elegance. Every event we create is
            personalized to reflect your unique story and vision.
          </p>

          <p>
            From venue selection to décor, catering, and entertainment — we manage
            every detail with perfection so you can enjoy your special day without stress.
          </p>

          <!-- HIGHLIGHTS -->
          <div class="about-highlights">
            <div><i class="fa-solid fa-heart"></i> 200+ Weddings Managed</div>
            <div><i class="fa-solid fa-star"></i> Premium Decoration</div>
            <div><i class="fa-solid fa-gem"></i> Luxury Experience</div>
          </div>

          <!-- BUTTON -->
          <!-- <a href="./BookNow>jsp" class="about-btn">
            Book Your Event
          </a> -->
          <button onclick="window.location.href='<%=request.getContextPath()%>/BookNow.jsp'" class="about-btn">Book Your Event</button>

        </div>
      </div>

    </div>

  </div>
</section>



<!-- FOOTER -->
<footer class="footer-section">
    <p>© 2026 Dream Wedding Planner</p>
</footer>

</body>
</html>