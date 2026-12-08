<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Error Page</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f8d7da; color: #721c24; padding: 20px; }
        .container { border: 1px solid #f5c6cb; background-color: #f8d7da; padding: 20px; border-radius: 5px; }
        h1 { color: #721c24; }
        pre { background-color: #f1f1f1; padding: 10px; border-radius: 5px; overflow-x: auto; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Oops! An Error Occurred</h1>
        <p><strong>Error Message:</strong> ${exception.message}</p>
        <p><strong>Exception Type:</strong> ${exception}</p>
        <h3>Stack Trace:</h3>
        <pre>
            <%
                exception.printStackTrace(new java.io.PrintWriter(out));
            %>
        </pre>
        <p>Please contact the administrator if this issue persists.</p>
    </div>
</body>
</html>
