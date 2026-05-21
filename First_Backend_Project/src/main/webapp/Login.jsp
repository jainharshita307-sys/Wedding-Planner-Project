<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Wedding Login</title>

<!-- Bootstrap -->

<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<!-- Font Awesome -->

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

*{

margin:0;

padding:0;

box-sizing:border-box;

font-family:'Poppins',sans-serif;

}

body{

height:100vh;

display:flex;

justify-content:center;

align-items:center;

overflow:hidden;

position:relative;

}

/* BACKGROUND */

body::before{

content:"";

position:absolute;

width:100%;

height:100%;

background:

linear-gradient(rgba(0,0,0,0.35),
rgba(0,0,0,0.35)),

url('Image/background/wedding1.avif');

background-size:cover;

background-position:center;

filter:blur(6px);

transform:scale(1.1);

z-index:-1;

}

/* LOGIN BOX */

.login-box{

width:420px;

padding:40px;

background:rgba(255,255,255,0.15);

backdrop-filter:blur(15px);

border-radius:25px;

border:1px solid rgba(255,255,255,0.2);

box-shadow:0 8px 32px rgba(0,0,0,0.25);

color:white;

animation:fadeIn 1s ease;

}

@keyframes fadeIn{

from{

opacity:0;

transform:translateY(30px);

}

to{

opacity:1;

transform:translateY(0);

}

}

.login-title{

text-align:center;

font-size:34px;

font-weight:bold;

margin-bottom:30px;

color:white;

}

.login-title i{

color:#ffccd5;

}

/* LOGIN TYPE BUTTONS */

.role-btn-box{

display:flex;

justify-content:center;

align-items:center;

gap:12px;

margin-bottom:25px;

flex-wrap:wrap;

}
.role-btn{

border:none;

padding:12px 24px;

border-radius:40px;

font-weight:600;

transition:0.3s;

min-width:160px;

font-size:16px;

box-shadow:0 4px 12px rgba(0,0,0,0.15);

}

.user-role{

background:rgba(255,255,255,0.9);

color:#d63384;

}

.admin-role{

background:linear-gradient(to right,#d63384,#ff758c);

color:white;

}

.role-btn:hover{

transform:scale(1.05);

}

/* INPUTS */

.input-group{

margin-bottom:20px;

}

.input-group-text{

background:rgba(255,255,255,0.2);

border:none;

color:white;

}

.form-control{

height:50px;

background:rgba(255,255,255,0.15);

border:none;

color:white;

border-radius:10px;

}

.form-control:focus{

background:rgba(255,255,255,0.2);

color:white;

box-shadow:none;

}

.form-control::placeholder{

color:#eee;

}

/* LOGIN BUTTON */

.login-btn{

width:100%;

height:50px;

border:none;

border-radius:30px;

background:linear-gradient(to right,#ff758c,#ff7eb3);

color:white;

font-size:18px;

font-weight:600;

transition:0.3s;

}

.login-btn:hover{

transform:translateY(-2px);

box-shadow:0 5px 15px rgba(255,118,140,0.4);

}

/* REGISTER */

.register-text{

text-align:center;

margin-top:20px;

color:white;

}

.register-text a{

color:#ffd6e0;

text-decoration:none;

font-weight:bold;

}

.register-text a:hover{

text-decoration:underline;

}

/* ALERT */

.alert{

border-radius:12px;

}

</style>

</head>

<body>

<div class="login-box">

<h2 class="login-title">

<i class="fa-solid fa-heart"></i>

Wedding Login

</h2>

<!-- SUCCESS MESSAGE -->

<%

String register=request.getParameter("register");

if(register!=null){

%>

<div class="alert alert-success">

Registration Successful. Please Login.

</div>

<%

}

%>

<!-- LOGOUT MESSAGE -->

<%

String logout=request.getParameter("logout");

if(logout!=null){

%>

<div class="alert alert-success">

Logout Successful

</div>

<%

}

%>

<!-- ERROR MESSAGE -->

<%

String error=request.getParameter("error");

if(error!=null){

%>

<div class="alert alert-danger">

Invalid Email or Password

</div>

<%

}

%>

<!-- ROLE BUTTONS -->

<div class="role-btn-box">

<button type="button"
class="role-btn user-role"
onclick="setRole('user')">

<i class="fa fa-user"></i>

User Login

</button>

<button type="button"
class="role-btn admin-role"
onclick="setRole('admin')">

<i class="fa fa-user-shield"></i>

Admin Login

</button>

</div>

<!-- FORM -->

<form action="LoginServlet"
method="post">

<input type="hidden"
name="role"
id="role"
value="user">

<!-- EMAIL -->

<div class="input-group">

<span class="input-group-text">

<i class="fa-solid fa-envelope"></i>

</span>

<input type="email"
name="email"
class="form-control"
placeholder="Enter Email"
required>

</div>

<!-- PASSWORD -->

<div class="input-group">

<span class="input-group-text">

<i class="fa-solid fa-lock"></i>

</span>

<input type="password"
name="password"
class="form-control"
placeholder="Enter Password"
required>

</div>

<!-- BUTTON -->

<button class="login-btn">

Login

</button>

</form>

<!-- REGISTER -->

<div class="register-text">

Don't have an account?

<a href="<%=request.getContextPath()%>/Register.jsp">

Register

</a>

</div>

</div>

<!-- SCRIPT -->

<script>

function setRole(type){

document.getElementById(
"role"
).value = type;

}

</script>

</body>

</html>