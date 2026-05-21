<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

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

    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="index.jsp">
    <link rel="stylesheet" href="About.jsp">
    <link rel="stylesheet" href="Service.jsp">
    <link rel="stylesheet" href="BookNow.jsp">
    <link rel="stylesheet" href="Contact.jsp">
    
    <style>
    .hb-contact-premium-imagebox {
  height: 100%;
  min-height: 400px;
  border-radius: 20px;

  background-image: url("https://images.unsplash.com/photo-1519225421980-715cb0215aed?w=1200");

  background-size: cover;
  background-position: center;
  background-repeat: no-repeat;

  position: relative;
  overflow: hidden;
}
    </style>
    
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

<!-- CONTACT SECTION -->
<section class="hb-contact-premium-section py-5 mt-5">
  <div class="container">

    <!-- Heading -->
    <div class="text-center mb-5">
      <h2 class="hb-contact-premium-title">Contact Our Wedding Planners</h2>
      <p class="hb-contact-premium-subtitle">Let’s plan your dream wedding 💍</p>
    </div>

    <div class="row g-4 align-items-stretch">

      <!-- LEFT IMAGE -->
      <div class="col-lg-5">
        <div class="hb-contact-premium-imagebox">
          <div class="hb-contact-overlay">
            <h3>Plan Your Special Day</h3>
            <p>Pune, Maharashtra</p>
          </div>
        </div>
      </div>

      <!-- RIGHT FORM -->
      <div class="col-lg-7">
        <div class="hb-contact-premium-formbox">

          <form action="ContactServlet" method="post">

<div class="row">

<div class="col-md-6 mb-3">

<input type="text"
name="name"
class="form-control hb-input"
placeholder="Your Name"
required>

</div>

<div class="col-md-6 mb-3">

<input type="email"
name="email"
class="form-control hb-input"
placeholder="Your Email"
required>

</div>

</div>

<div class="mb-3">

<input type="tel"
name="phone"
class="form-control hb-input"
placeholder="Phone Number"
required>

</div>

<div class="mb-3">

<input type="text"
name="eventType"
class="form-control hb-input"
placeholder="Event Type (Wedding, Reception, etc.)">

</div>

<div class="mb-3">

<textarea
name="message"
class="form-control hb-input"
rows="4"
placeholder="Tell us about your event (date, guests, location)"
required></textarea>

</div>

<button type="submit"
class="btn hb-premium-btn w-100">

Send Enquiry 💌

</button>

</form>

          <!-- CONTACT INFO -->
          <div class="hb-contact-bottom-info mt-4">
            <div><i class="fa-solid fa-phone"></i> +91 98765 43210</div>
            <div><i class="fa-solid fa-envelope"></i> dreamweddings@gmail.com</div>
            <div><i class="fa-solid fa-location-dot"></i> Pune, Maharashtra</div>
          </div>

        </div>
      </div>

    </div>

    <!-- GOOGLE MAP -->
    <div class="mt-5 mb-5">
      <iframe 
        src="https://maps.google.com/maps?q=pune&t=&z=13&ie=UTF8&iwloc=&output=embed"
        class="hb-map-frame">
      </iframe>
    </div>

  </div>
</section>

<!-- POPUP -->
<div class="hb-premium-popup" id="hbPremiumPopup">
  <div class="hb-premium-popup-card">
    <i class="fa-solid fa-circle-check"></i>
    <h4>Enquiry Sent Successfully</h4>
    <p>Our team will contact you soon.</p>
    <button onclick="hbClosePremium()" class="btn btn-dark mt-2">OK</button>
  </div>
</div>

<!-- SCRIPT -->
<script>
function hbPremiumContact(e){
  e.preventDefault();
  document.getElementById("hbPremiumPopup").style.display="flex";
}

function hbClosePremium(){
  document.getElementById("hbPremiumPopup").style.display="none";
}
</script>
</body>
</html>