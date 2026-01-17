<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>User Registration</title>

<style>
body {
    margin: 0;
    padding: 0;
    font-family: "Segoe UI", Arial, sans-serif;
    background: linear-gradient(135deg, #e3f2fd, #f5f5f5);
}
h2 {
    text-align: center;
    margin-top: 40px;
    color: #0d47a1;
}
form {
    width: 420px;
    margin: 30px auto;
    background: #ffffff;
    border-radius: 10px;
    padding: 25px 30px;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
}
label {
    display: block;
    margin-bottom: 6px;
    font-weight: 600;
}
input {
    width: 100%;
    padding: 10px;
    margin-bottom: 15px;
    border: 1px solid #ccc;
    border-radius: 6px;
}
button {
    width: 100%;
    padding: 12px;
    background: #1976d2;
    color: #fff;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    font-weight: bold;
}
button:hover {
    background: #0d47a1;
}
.error {
    color: red;
    text-align: center;
    font-weight: bold;
    margin-bottom: 15px;
}
</style>
</head>

<body>

<h2>User Registration</h2>

<!-- ✅ ERROR MESSAGE WITHOUT JSTL -->
<%
    String error = request.getParameter("error");
    if ("emailExists".equals(error)) {
%>
    <div class="error">
        Email already registered
    </div>
<%
    }
%>

<form action="registerUser" method="post">

    <label>Name</label>
    <input type="text" name="name" required />

    <label>Email</label>
    <input type="email" name="email" required />

    <label>Password</label>
    <input type="password" name="password" required />

    <button type="submit">Register</button>
</form>

</body>
</html>
