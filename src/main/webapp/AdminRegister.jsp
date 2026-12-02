<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Staff Registration</title>
</head>
<body>
<form method="post" action="Adminregister">
<h1>Staff Registration</h1>
<input type="text" placeholder="Enter your  id" name="id" required>
<br>
<input type="text" placeholder="Enter your name" name="name" required>
<br>
<input type="text" placeholder="Enter your role" name="role" required>
<br>
<input type="text" placeholder="Enter your password" name="password" required>
<br> 
<button type="submit">Register</button>
</form>

</body>
</html>