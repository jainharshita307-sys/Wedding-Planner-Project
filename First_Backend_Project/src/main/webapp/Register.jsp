<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Wedding Register</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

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

/* Background */

body::before{

    content:"";

    position:absolute;

    width:100%;
    height:100%;

    background:
    linear-gradient(rgba(0,0,0,0.4),
    rgba(0,0,0,0.4)),
    url('Image/background/wedding1.avif');

    background-size:cover;
    background-position:center;

    filter:blur(6px);

    transform:scale(1.1);

    z-index:-1;
}

/* Register Box */

.register-box{

    width:450px;

    padding:40px;

    background:rgba(255,255,255,0.15);

    backdrop-filter:blur(15px);

    border-radius:25px;

    border:1px solid rgba(255,255,255,0.2);

    box-shadow:0 8px 32px rgba(0,0,0,0.25);

    color:white;
}

/* Title */

.register-title{

    text-align:center;

    font-size:34px;

    font-weight:bold;

    margin-bottom:30px;
}

.register-title i{
    color:#ffd6e0;
}

/* Inputs */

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
}

.form-control:focus{

    background:rgba(255,255,255,0.2);

    color:white;

    box-shadow:none;
}

.form-control::placeholder{
    color:#eee;
}

/* Button */

.register-btn{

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

.register-btn:hover{

    transform:translateY(-2px);

    box-shadow:0 5px 15px rgba(255,118,140,0.4);
}

/* Login Link */

.login-text{

    text-align:center;

    margin-top:20px;
}

.login-text a{

    color:#ffd6e0;

    text-decoration:none;

    font-weight:bold;
}

.login-text a:hover{
    text-decoration:underline;
}

.alert{
    border-radius:12px;
}

</style>

</head>

<body>

<div class="register-box">

    <h2 class="register-title">
        <i class="fa-solid fa-heart"></i>
        Register
    </h2>

    <%
        String success=request.getParameter("success");

        if(success!=null){
    %>

    <div class="alert alert-success">
        Registration Successful
    </div>

    <%
        }
    %>

    <form action="RegisterServlet" method="post">

        <!-- Name -->

        <div class="input-group">

            <span class="input-group-text">
                <i class="fa-solid fa-user"></i>
            </span>

            <input type="text"
            name="name"
            class="form-control"
            placeholder="Enter Name"
            required>

        </div>

        <!-- Email -->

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

        <!-- Password -->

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

        <button class="register-btn">
            Register
        </button>

    </form>

    <div class="login-text">

        Already have an account?

        <a href="Login.jsp">
            Login
        </a>

    </div>

</div>

</body>
</html>