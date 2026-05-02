<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Users</title>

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
text-align:center;
margin-top:20px;
}

/* Table */
table{
border-collapse:collapse;
}

th,td{
padding:10px;
}

</style>

</head>
<body>

<!-- Navbar -->
<div class="navbar">
<a href="home.jsp">Home</a>
<a href="Register.jsp">Register</a>
<a href="login.jsp">Login</a>
<a href="all-users">All Users</a>
</div>

<h2 class="title">All Users</h2>

<table border="2" width="100%">
<thead style="background-color:pink" align="center">
<tr>
<th>Name</th>
<th>Email</th>
<th>Password</th>
<th>City</th>
<th>Gender</th>
</tr>
</thead>

<tbody style="background-color:lightblue" align="center">

<c:forEach var="user" items="${users}">
<tr>
<td>${user.name}</td>
<td>${user.email}</td>
<td>${user.password}</td>
<td>${user.city}</td>
<td>${user.gender}</td>
</tr>
</c:forEach>

</tbody>
</table>

</body>
</html>