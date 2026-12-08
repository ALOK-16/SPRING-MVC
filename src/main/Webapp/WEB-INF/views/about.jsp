<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>About Us - MyApp</title>
    <style>
        body {
            font-family: Arial, Helvetica, sans-serif;
            background-color: #f5f7fa;
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 900px;
            margin: 50px auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 6px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        h1 {
            color: #2c3e50;
            margin-bottom: 10px;
        }
        p {
            color: #555;
            line-height: 1.6;
        }
        .info-box {
            margin-top: 25px;
            padding: 20px;
            background-color: #f0f3f7;
            border-left: 5px solid #3498db;
        }
        footer {
            margin-top: 40px;
            text-align: center;
            font-size: 13px;
            color: #888;
        }
    </style>
</head>
<body>

<div class="container">

    <h1>About MyApp</h1>

    <p>
        <strong>MyApp</strong> is a simple Spring MVC application built using
        <em>Spring MVC, JSP, Maven, and Apache Tomcat</em>.
        The purpose of this project is to understand how a traditional
        Java web application works end-to-end.
    </p>

    <p>
        This application follows the <strong>MVC (Model–View–Controller)</strong>
        architecture where:
    </p>

    <ul>
        <li>Controllers handle requests</li>
        <li>Models carry data</li>
        <li>JSPs render the view</li>
    </ul>

    <div class="info-box">
        <p><strong>Developer:</strong> ${developerName}</p>
        <p><strong>Technology Stack:</strong> ${techStack}</p>
        <p><strong>Version:</strong> ${version}</p>
    </div>

    <footer>
        © 2026 MyApp | Built with Spring MVC
    </footer>

</div>

</body>
</html>
