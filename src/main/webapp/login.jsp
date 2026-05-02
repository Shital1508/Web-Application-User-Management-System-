<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>

<style>

/* Navbar */
.navbar{
    background-color:#333;
    padding:15px;
}

.navbar a{
    color:white;
    text-decoration:none;
    margin-right:20px;
    font-size:18px;
}

.navbar a:hover{
    color:#00c3ff;
}

/* Body */
body{
    margin:0;
    padding:0;
    font-family: Arial, sans-serif;
    background: linear-gradient(to right,#4facfe,#00f2fe);
}

/* Center login box */
.container{
    height:90vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

/* Login box */
.login-box{
    background:white;
    padding:30px;
    border-radius:10px;
    width:300px;
    box-shadow:0 4px 15px rgba(0,0,0,0.2);
    text-align:center;
}

.login-box h2{
    margin-bottom:10px;
}

/* Register link styling */
.register-link{
    display:block;
    margin-bottom:15px;
    text-decoration:none;
    background-color:#28a745;
    color:white;
    padding:8px;
    border-radius:5px;
    font-size:14px;
}

.register-link:hover{
    background-color:#218838;
}

/* Inputs */
.login-box input{
    width:100%;
    padding:10px;
    margin:8px 0;
    border:1px solid #ccc;
    border-radius:5px;
}

/* Login button */
.login-box input[type="submit"]{
    background:#4facfe;
    color:white;
    border:none;
    cursor:pointer;
    font-size:16px;
}

.login-box input[type="submit"]:hover{
    background:#007bff;
}

</style>

</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <a href="home.jsp">Home</a>
    <a href="Register.jsp">Register</a>
    <a href="login.jsp">Login</a>
</div>

<div class="container">

<div class="login-box">

<h3 style="color:red">${msg}</h3>

<h2>Login</h2>

<a href="Register.jsp" class="register-link">
New user ? Please register first
</a>

<form action="do-login" method="post">

<input type="email" placeholder="Enter Email" name="email" required>

<input type="password" placeholder="Enter Password" name="password" required>

<br><br>

<input type="submit" value="Login">

</form>

</div>

</div>

</body>
</html>