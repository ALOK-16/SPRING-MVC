<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Modern Search</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #667eea, #764ba2);
        }

        .container {
            background: white;
            padding: 40px;
            border-radius: 15px;
            width: 400px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            text-align: center;
        }

        h2 {
            margin-bottom: 25px;
            color: #333;
        }

        .search-box {
            display: flex;
            gap: 10px;
        }

        input[type="text"] {
            flex: 1;
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 14px;
            transition: 0.3s;
        }

        input[type="text"]:focus {
            border-color: #667eea;
            outline: none;
            box-shadow: 0 0 5px rgba(102,126,234,0.5);
        }

        button {
            padding: 12px 20px;
            border-radius: 8px;
            border: none;
            background: #667eea;
            color: white;
            font-size: 14px;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: #5a67d8;
        }

        .result {
            margin-top: 25px;
            padding: 15px;
            border-radius: 8px;
            background: #f4f6ff;
            color: #333;
            font-weight: bold;
        }
    </style>

</head>
<body>

<div class="container">
    <h2>🔍 Search Here</h2>

    <form action="search"method="get">
        <div class="search-box">
            <input type="text" name="query" placeholder="Type something..." required>
            <button type="submit">Search</button>
        </div>
    </form>

    <%
        String searchValue = request.getParameter("query");
        if (searchValue != null && !searchValue.trim().isEmpty()) {
    %>
        <div class="result">
            You searched for: <%= searchValue %>
        </div>
    <%
        }
    %>

</div>

</body>
</html>
