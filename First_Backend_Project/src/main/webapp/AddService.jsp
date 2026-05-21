<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Add Service</title>

<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body class="bg-light">

<div class="container mt-5">

<div class="card shadow p-4">

<h2 class="text-center text-danger mb-4">

Add New Service

</h2>

<form action="<%=request.getContextPath()%>/AddServiceServlet"
method="post">

<input type="text"
name="serviceName"
placeholder="Enter Service Name"
class="form-control mb-3"
required>

<input type="number"
name="price"
placeholder="Enter Price"
class="form-control mb-3"
required>

<input type="text"
name="image"
placeholder="Enter Image URL"
class="form-control mb-3"
required>

<button class="btn btn-danger w-100">

Add Service

</button>

</form>

</div>

</div>

</body>

</html>