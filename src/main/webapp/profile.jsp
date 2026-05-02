<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Details</title>

<style>

body{
    margin:0;
    font-family: Arial, sans-serif;
    background-color:#f2f2f2;
}

/* Navbar style */
.navbar{
    background-color:#333;
    padding:14px;
}

/* Links */
.navbar a{
    color:white;
    text-decoration:none;
    margin-right:20px;
    font-size:18px;
}

/* Hover effect */
.navbar a:hover{
    color:#00c3ff;
}

/* Container */
.container{
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.2);
    width:350px;
    margin:50px auto;
}

h2{
    text-align:center;
    color:#333;
    margin-bottom:20px;
}

.info{
    font-size:18px;
    margin:10px 0;
    padding:8px;
    border-bottom:1px solid #ddd;
}

.label{
    font-weight:bold;
    color:#444;
}

</style>

</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <a href="index.jsp">Home</a>
    <a href="register.jsp">Register</a>
    <a href="login.jsp">Login</a>
</div>

<!-- User Details -->
<div class="container">

<h2>User Details</h2>

<div class="info"><span class="label">Name :</span> ${user.name}</div>
<div class="info"><span class="label">Email :</span> ${user.email}</div>
<div class="info"><span class="label">Password :</span> ${user.password}</div>
<div class="info"><span class="label">City :</span> ${user.city}</div>
<div class="info"><span class="label">Gender :</span> ${user.gender}</div>

</div>

</body>
</html>