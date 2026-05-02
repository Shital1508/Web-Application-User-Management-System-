<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Page</title>

<style>

body{
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #74ebd5, #ACB6E5);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

/* Form Design */

form{
    background-color: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 0 15px rgba(0,0,0,0.2);
    width: 320px;
}

h1{
    text-align: center;
    color: #333;
}

/* Login link button */

.login-link{
display:block;
text-align:center;
margin-bottom:15px;
text-decoration:none;
background-color:#2196F3;
color:white;
padding:8px;
border-radius:5px;
font-size:14px;
}

.login-link:hover{
background-color:#0b7dda;
}

/* Labels */

label{
    font-weight: bold;
}

/* Inputs */

input, select{
    width: 100%;
    padding: 8px;
    margin: 8px 0 15px 0;
    border-radius: 5px;
    border: 1px solid #ccc;
}

input[type="radio"]{
    width: auto;
    margin-right: 5px;
}

/* Register Button */

input[type="submit"]{
    background-color: #4CAF50;
    color: white;
    border: none;
    cursor: pointer;
    font-size: 16px;
}

input[type="submit"]:hover{
    background-color: #45a049;
}

</style>

</head>
<body>

<form action="do-registration" method="post">

<a href="login.jsp" class="login-link">
Already have an account? Login
</a>

<h3 style="color:green; text-align:center;">${msg}</h3>

<h1>Register Page</h1>

<label>Name:</label>
<input type="text" name="name" required>

<label>Email:</label>
<input type="email" name="email" required>

<label>Password:</label>
<input type="password" name="password" required>

<label>City:</label>
<select required name="city">
<option value="">Select City</option>
<option>Pune</option>
<option>Mumbai</option>
<option>Delhi</option>
</select>

<label>Gender:</label><br>
<input type="radio" name="gender" value="Male"> Male
<input type="radio" name="gender" value="Female"> Female
<br><br>

<input type="submit" value="Register">

</form>

</body>
</html>