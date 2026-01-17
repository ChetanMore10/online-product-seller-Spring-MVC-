<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<title>View Products</title>

<style>
body {
	font-family: Arial;
	background-color: #f4f6f8;
	padding: 30px;
}

.container {
	width: 80%;
	margin: auto;
	background: #fff;
	padding: 20px;
	border-radius: 6px;
}

h2 {
	text-align: center;
	color: #2e7d32;
}

table {
	width: 100%;
	border-collapse: collapse;
	margin-top: 20px;
}

th, td {
	padding: 10px;
	border-bottom: 1px solid #ccc;
	text-align: center;
}

th {
	background: #1976d2;
	color: white;
}

.no-data {
	text-align: center;
	color: red;
	margin-top: 20px;
}
</style>
</head>

<body>

	<div class="container">
		<h2>Product List</h2>

		<c:choose>
			<c:when test="${empty products}">
				<p class="no-data">No products available</p>
			</c:when>

			<c:otherwise>
				<table>
					<tr>
						<th>ID</th>
						<th>Name</th>
						<th>Price</th>
						<th>Quantity</th>
					</tr>

					<c:forEach var="p" items="${products}">
						<tr>
							<td>${p.id}</td>
							<td>${p.name}</td>
							<td>${p.price}</td>
							<td>${p.quantity}</td>

							<!-- ACTION COLUMN -->
							<td><a
								href="${pageContext.request.contextPath}/editProduct?id=${p.id}">
									Edit </a> | <a
								href="${pageContext.request.contextPath}/deleteProduct?id=${p.id}"
								onclick="return confirm('Are you sure you want to delete this product?');">
									Delete </a></td>
						</tr>
					</c:forEach>

				</table>
			</c:otherwise>
		</c:choose>

		<br> <a href="${pageContext.request.contextPath}/home">Back
			to Home</a>
	</div>

</body>
</html>
