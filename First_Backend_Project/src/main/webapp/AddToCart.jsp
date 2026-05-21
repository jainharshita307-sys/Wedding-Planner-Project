<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.*" %>



<%
ArrayList<String> names =
(ArrayList<String>)session.getAttribute("cartNames");

ArrayList<Integer> prices =
(ArrayList<Integer>)session.getAttribute("cartPrices");

if(names==null){
names=new ArrayList<>();
prices=new ArrayList<>();
}

String serviceName=request.getParameter("serviceName");
String servicePrice=request.getParameter("servicePrice");

if(serviceName!=null){

names.add(serviceName);
prices.add((int)Double.parseDouble(servicePrice));

session.setAttribute("cartNames",names);
session.setAttribute("cartPrices",prices);

}

String delete=request.getParameter("delete");

if(delete!=null){

int index=Integer.parseInt(delete);

names.remove(index);
prices.remove(index);

}

int total=0;

for(int p:prices){
total+=p;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>My Cart</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
background:#fff5f7;
font-family:Poppins;
}

.cart-box{
background:white;
padding:40px;
border-radius:25px;
box-shadow:0 10px 30px rgba(0,0,0,0.08);
}

.cart-title{
font-size:40px;
font-weight:700;
color:#d63384;
}

.table th{
background:#ffedf3;
}

.total-box{
font-size:30px;
font-weight:bold;
color:#e91e63;
}

.btn-custom{
padding:12px 30px;
border-radius:50px;
font-weight:600;
}

</style>

</head>

<body>

<div class="container py-5">

<div class="cart-box">

<h1 class="cart-title mb-4">
Your Wedding Cart 💍
</h1>

<table class="table table-bordered">

<tr>
<th>Service</th>
<th>Price</th>
<th>Action</th>
</tr>

<%
for(int i=0;i<names.size();i++){
%>

<tr>

<td><%=names.get(i)%></td>

<td>₹<%=prices.get(i)%></td>

<td>

<a href="AddToCart.jsp?delete=<%=i%>"
class="btn btn-danger">
Delete
</a>

</td>

</tr>

<%
}
%>

</table>

<div class="text-end total-box">
Total : ₹<%=total%>
</div>

<div class="mt-4 d-flex gap-3">

<a href="Service.jsp"
class="btn btn-secondary btn-custom">
Continue Service
</a>

<a href="BookNow.jsp"
class="btn btn-success btn-custom">

Booking Service

</a>

</div>

</div>

</div>

</body>
</html>