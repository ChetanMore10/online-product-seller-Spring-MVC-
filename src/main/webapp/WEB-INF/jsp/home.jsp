<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>User Home</title>

<style>
body {
    font-family: Arial;
    background-color: #f4f6f8;
}
.container {
    width: 650px;
    margin: 80px auto;
    background: white;
    padding: 25px;
    border-radius: 6px;
    box-shadow: 0 0 10px rgba(0,0,0,0.1);
}
h2 {
    color: #2e7d32;
}
.info p {
    margin: 8px 0;
}
.btn {
    display: inline-block;
    margin: 10px 5px;
    padding: 8px 15px;
    background: #1976d2;
    color: white;
    text-decoration: none;
    border-radius: 4px;
}
.logout {
    background: #d32f2f;
}
</style>
</head>

<body>
<div class="container">

    <h2>Welcome, ${user.name} 👋</h2>

    <div class="info">
        <p><b>User ID:</b> ${user.id}</p>
        <p><b>Email:</b> ${user.email}</p>
    </div>

    <hr>

    <a href="${pageContext.request.contextPath}/addProduct" class="btn">Add Product</a>
    <a href="${pageContext.request.contextPath}/viewProducts" class="btn">View Products</a>
    <a href="${pageContext.request.contextPath}/logout" class="btn logout">Logout</a>

</div>
</body>
</html>
