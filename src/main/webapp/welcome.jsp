<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%-- Import your User class --%>
<%@ page import="com.cisco.beans.User" %>
<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome</title>
</head>
<body>
    <%-- 3. Display the welcome message --%>
    <h2>Welcome, <%= user.getUsername() %></h2>
    
    <p>You have successfully logged in.</p>
    
    <%-- You can add a logout link here later --%>
    <%-- <a href="logout">Logout</a> --%>
</body>
</html>