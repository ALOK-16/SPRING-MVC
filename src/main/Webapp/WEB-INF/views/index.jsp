<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>My Spring MVC App</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            padding: 40px;
        }
        .card {
            background: #ffffff;
            padding: 25px;
            max-width: 500px;
            margin: auto;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        h1 {
            color: #2c3e50;
        }
        ul {
            padding-left: 20px;
        }
        .footer {
            margin-top: 20px;
            font-size: 13px;
            color: #888;
        }
    </style>
</head>
<body>

<div class="card">
    <h1>Welcome, ${username} 👋</h1>

    <p>
        You are currently learning:
        <strong>${role}</strong>
    </p>

    <h3>Your Skills</h3>
    <ul>
        <c:forEach var="skill" items="${skills}">
            <li>${skill}</li>
        </c:forEach>
    </ul>

    <div class="footer">
        <p>Powered by Spring MVC + JSP</p>
    </div>
</div>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>

<%
String name = (String) request.getAttribute("name");
Integer id=(Integer)request.getAttribute("id");
List<String> frnd=(List<String>)request.getAttribute("friend");
%>

<h1>Name is <%= name %></h1>
<h1>ID is <%= id %></h1>
<% for(String f : frnd) { %>
    <p><%= f %></p>
<% } %>


</body>
</html>
