<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Web App</title>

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

/* Heading */
.title{
    color:red;
    font-size:50px;
    text-align:center;
    background-color:black;
    margin:0;
    padding:15px;
}

/* Box */
.box{
    width:500px;
    height:420px;
    border:2px solid black;
    margin:50px auto;
    text-align:center;
    display:flex;
    justify-content:center;
    align-items:center;
    flex-direction:column;
    background-color:#f4f4f4;
    border-radius:10px;
}

/* Buttons */
.btn{
    font-size:25px;
    text-decoration:none;
    color:white;
    padding:10px 20px;
    font-weight:bold;
    margin:10px;
    border-radius:5px;
    transition:0.3s;
}

/* Login button */
.login{
    background-color:#007bff;
}

/* Register button */
.register{
    background-color:#ff9800;
}

/* Get Users button */
.users{
    background-color:#28a745;
}

/* Hover effect */
.btn:hover{
    transform:scale(1.05);
    opacity:0.9;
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

<h1 class="title">This is my first web App</h1>

<div class="box">

<a href="login.jsp" class="btn login">Login Here</a>

<a href="Register.jsp" class="btn register">Register Here</a>

<a href="all-users" class="btn users">Get All Users</a>

</div>

</body>
</html>