<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String error = (String) request.getAttribute("error");
%>
<h1>Register</h1>

<% if (error != null) { %>
    <p style="color:red;"><%= error %></p>
<% } %>

<form action="register" method="post">

    Name:
    <input type="text" name="name"><br><br>

    Email:
    <input type="email" name="email"><br><br>

    Password:
    <input type="password" name="password"><br><br>

    <button type="submit">Register</button>

</form>

<a href="login">Login</a>