<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
</head>
<body>

    <h2>Login</h2>

    <form action="LoginServlet" method="post">
        <div>
            <label>Username:</label>
            <input type="text" id="username" name="username">
        </div>
        <br>
        <div>
            <label>Password:</label>
            <input type="password" id="password" name="password">
        </div>
        <br>
        <div>
            <input type="submit" value="Login">
        </div>
    </form>

</body>
</html>