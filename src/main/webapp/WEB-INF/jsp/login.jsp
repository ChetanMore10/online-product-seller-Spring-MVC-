<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>User Login</title>

<style>
form {
    width: 350px;
    margin: auto;
    border: 1px solid #ccc;
    padding: 20px;
    border-radius: 6px;
}
label {
    font-weight: bold;
}
input {
    width: 100%;
    padding: 7px;
    margin-bottom: 10px;
}
button {
    width: 100%;
    padding: 8px;
    background-color: #2e7d32;
    color: white;
    border: none;
    font-size: 16px;
}
</style>
</head>

<body>
<h2 align="center">User Login</h2>

<form action="loginUser" method="post">
    <label>Email</label>
    <input type="email" name="email" required />

    <label>Password</label>
    <input type="password" name="password" required />

    <button type="submit">Login</button>
</form>

</body>
</html>
