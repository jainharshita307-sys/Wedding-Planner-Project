<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.*" %>



<%
ArrayList<String> names =
(ArrayList<String>)session.getAttribute("cartNames");

ArrayList<Integer> prices =
(ArrayList<Integer>)session.getAttribute("cartPrices");

int total=0;

String services="";

if(names!=null){

for(int i=0;i<names.size();i++){

services += names.get(i);

if(i!=names.size()-1){
services += ", ";
}

total += prices.get(i);

}

}
%>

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
}

.booking-wrapper{
margin-top:100px;
min-height:100vh;
display:flex;
align-items:center;
padding-bottom:40px;
}

/* .left-image{
height:100%;
width:100%;
object-fit:cover;
border-radius:30px 0 0 30px;
} */

.left-image{
width:100%;
height:100%;

min-height:950px;

object-fit:cover;

border-radius:30px 0 0 30px;

display:block;
}

.row.w-100{
min-height:950px;
}

.form-section{
background:white;
padding:50px;
border-radius:0 30px 30px 0;
box-shadow:0 10px 30px rgba(0,0,0,0.08);
}

.form-title{
font-size:40px;
font-weight:700;
color:#d63384;
margin-bottom:10px;
}

.form-subtitle{
color:gray;
margin-bottom:30px;
}

.form-control{
padding:12px;
border-radius:12px;
}

.book-btn{
background:linear-gradient(45deg,#ff4d6d,#ff758f);
border:none;
padding:14px;
width:100%;
border-radius:50px;
font-size:18px;
font-weight:600;
color:white;
}

.book-btn:hover{
transform:scale(1.02);
}

.total-price{
font-size:28px;
font-weight:bold;
color:#e91e63;
}

.payment-btn{

padding:10px 25px;

border-radius:12px;

font-size:18px;

font-weight:600;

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

<div class="container booking-wrapper">

<div class="row w-100">

<!-- LEFT IMAGE -->

<div class="col-md-6 p-0">

<!-- <img
src="Image/illustration/Servicephoto"
class="left-image"> -->
<img src="./Image/illustration/Servicephoto.avif" class="img-fluid left-image">

</div>

<!-- RIGHT FORM -->

<div class="col-md-6 p-0">

<div class="form-section">

<h1 class="form-title">
Book Your Wedding
</h1>

<p class="form-subtitle">
Plan your special day with elegance 💍
</p>

<form action="BookingServlet" method="post">

<div class="mb-3">

<label>Your Name</label>

<input type="text"
name="name"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Phone Number</label>

<input type="text"
name="phone"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Email</label>

<input type="email"
name="email"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Selected Services</label>

<textarea
name="serviceName"
class="form-control"
readonly><%=services%></textarea>

</div>

<div class="mb-3">

<label>Total Price</label>

<input type="text"
name="totalPrice"
value="<%=total%>"
class="form-control total-price"
readonly>

</div>

<div class="mb-3">

<label>Event Type</label>

<select name="eventType"
class="form-control">

<option>Wedding</option>
<option>Reception</option>
<option>Haldi</option>
<option>Mehendi</option>

</select>

</div>

<div class="mb-3">

<label>Booking Date</label>

<input type="date"
name="bookingDate"
id="bookingDate"
class="form-control"> 

</div>

<!-- PAYMENT METHOD -->

<div class="mb-3">

<label class="fw-bold">
Payment Method
</label>

<select
id="paymentSelect"
name="paymentMethod"
class="form-control"
onchange="openPaymentModal()"
required>

<option value="">
Select Payment Method
</option>

<option value="UPI">
UPI
</option>

<option value="Card">
Card
</option>

<option value="Cash">
Cash
</option>

</select>

</div>

<!-- PAYMENT SUCCESS -->

<div id="paymentSuccess"
class="alert alert-success text-center"
style="display:none;
font-size:22px;
border-radius:15px;">

<i class="fa fa-circle-check"></i>

Payment Successful 💖

</div>

<!-- PAYMENT MODAL -->

<div class="modal fade"
id="paymentModal"
tabindex="-1">

<div class="modal-dialog modal-dialog-centered">

<div class="modal-content p-4"
style="border-radius:30px;
background:#fffafc;">

<!-- HEADER -->

<div class="d-flex
justify-content-between
align-items-center">

<h1 style="
font-weight:700;
color:#d63384;">

<i class="fa fa-heart"></i>

Secure Checkout

</h1>

<button type="button"
class="btn-close"
data-bs-dismiss="modal">
</button>

</div>

<!-- AMOUNT -->

<div class="text-center mt-3">

<h4 style="color:gray;">

AMOUNT TO PAY

</h4>

<h1 style="
font-size:65px;
font-weight:bold;
color:#e91e63;">

₹<%=total%>

</h1>

</div>

<!-- PAYMENT ICONS -->

<div class="text-center mt-4">

<button class="btn btn-primary
me-2 payment-btn">

<i class="fa fa-credit-card"></i>

Card

</button>

<button class="btn btn-outline-primary
payment-btn">

<i class="fa fa-mobile-screen"></i>

UPI

</button>

</div>

<!-- UPI BOX -->

<div id="upiBox"
style="display:none;"
class="mt-4">

<label class="fw-bold">
UPI ID
</label>

<input type="text"
id="upiId"
class="form-control"
placeholder="example@upi">

</div>

<!-- CARD BOX -->

<div id="cardBox"
style="display:none;"
class="mt-4">

<label class="fw-bold">
Card Number
</label>

<input type="text"
class="form-control mb-3"
placeholder="1234 5678 9012 3456">

<label class="fw-bold">
Expiry Date
</label>

<input type="text"
class="form-control mb-3"
placeholder="MM/YY">

<label class="fw-bold">
CVV
</label>

<input type="password"
class="form-control"
placeholder="123">

</div>

<!-- CASH BOX -->

<div id="cashBox"
style="display:none;"
class="mt-4 text-center">

<div class="alert alert-warning">

<i class="fa fa-money-bill-wave"></i>

Cash Payment Selected <br>

Pay During Event Booking 💍

</div>

</div>

<!-- SECURE -->

<div class="text-center mt-4"
style="font-size:20px;
color:gray;">

<i class="fa fa-lock"></i>

256-bit SSL Secure Checkout

</div>

<!-- BUTTON -->

<div class="mt-4">

<button type="button"
class="btn btn-success w-100 p-3"
onclick="confirmPayment()"
style="
font-size:22px;
border-radius:15px;
font-weight:600;">

Pay ₹<%=total%>

</button>

</div>

</div>

</div>

</div>



<div class="mb-3">

<label>Event Location</label>

<input type="text"
name="location"
class="form-control">

</div>

<div class="mb-4">

<label>Additional Requirements</label>

<textarea
name="requirements"
class="form-control"
rows="3"></textarea>

</div>

<button class="book-btn">
Confirm Booking
</button>

</form>

</div>

</div>

</div>

</div>

<script>

function openPaymentModal(){

let payment =
document.getElementById(
"paymentSelect"
).value;

/* HIDE ALL */

document.getElementById(
"upiBox"
).style.display = "none";

document.getElementById(
"cardBox"
).style.display = "none";

document.getElementById(
"cashBox"
).style.display = "none";

/* OPEN MODAL */

let modal =
new bootstrap.Modal(
document.getElementById(
"paymentModal"
)
);

modal.show();

/* SHOW SELECTED */

if(payment=="UPI"){

document.getElementById(
"upiBox"
).style.display = "block";

}

if(payment=="Card"){

document.getElementById(
"cardBox"
).style.display = "block";

}

if(payment=="Cash"){

document.getElementById(
"cashBox"
).style.display = "block";

}

}

function confirmPayment(){

let payment =
document.getElementById(
"paymentSelect"
).value;

/* VALIDATION */

if(payment==""){

alert(
"Please Select Payment Method"
);

return;

}

if(payment=="UPI"){

let upi =
document.getElementById(
"upiId"
).value;

if(upi==""){

alert(
"Please Enter UPI ID"
);

return;

}

}

/* SUCCESS */

document.getElementById(
"paymentSuccess"
).style.display = "block";

/* CLOSE MODAL */

let modal =
bootstrap.Modal.getInstance(
document.getElementById(
"paymentModal"
)
);

modal.hide();

/* POPUP */

setTimeout(()=>{

alert(
"Payment Successful 💖"
);

},300);

}

</script>

<script>
window.onload = function () {

    let today = new Date();

    let dd = String(today.getDate()).padStart(2, '0');
    let mm = String(today.getMonth() + 1).padStart(2, '0');
    let yyyy = today.getFullYear();

    let minDate = yyyy + '-' + mm + '-' + dd;

    document.getElementById("bookingDate").setAttribute("min", minDate);
};
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>