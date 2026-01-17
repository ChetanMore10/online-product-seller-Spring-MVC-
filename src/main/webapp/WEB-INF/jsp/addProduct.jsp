<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
if (session.getAttribute("user") == null) {
	response.sendRedirect("login");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Add Product</title>

<style>
body {
	font-family: Arial;
	background-color: #f4f6f8;
}

.container {
	width: 500px;
	margin: 80px auto;
	background: white;
	padding: 25px;
	border-radius: 6px;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

h2 {
	text-align: center;
	color: #1976d2;
}

label {
	font-weight: bold;
}

input, textarea {
	width: 100%;
	padding: 8px;
	margin: 8px 0 15px 0;
}

button {
	width: 100%;
	padding: 10px;
	background-color: #1976d2;
	color: white;
	border: none;
	font-size: 16px;
}

button:hover {
	background-color: #0d47a1;
}

.back {
	display: block;
	text-align: center;
	margin-top: 15px;
}
</style>
</head>

<body>
	<div class="container">

		<h2>Add Product</h2>

		<form action="${pageContext.request.contextPath}/saveProduct"
			method="post">

			Name: <input type="text" name="name" /><br> <br> Price: <input
				type="number" name="price" /><br> <br> Quantity: <input
				type="number" name="quantity" /><br> <br> Description: <input
				type="text" name="description" /><br> <br> <input
				type="submit" value="Save Product" />
		</form>

		<a href="viewProducts" class="back">⬅ Back</a>
	</div>
</body>
</html>
