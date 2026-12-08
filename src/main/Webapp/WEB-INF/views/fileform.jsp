<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Registration Form</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #667eea, #764ba2);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .form-container {
            background: white;
            padding: 30px;
            border-radius: 12px;
            width: 450px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        label {
            font-weight: bold;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        input[type="tel"],
        input[type="number"],
        input[type="file"] {
            width: 100%;
            padding: 8px;
            margin: 6px 0 15px 0;
            border-radius: 6px;
            border: 1px solid #ccc;
        }

        .radio-group {
            margin: 8px 0 15px 0;
        }

        .btn-group {
            display: flex;
            justify-content: space-between;
        }

        input[type="submit"] {
            background-color: #667eea;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: #5a67d8;
        }

        input[type="reset"] {
            background-color: #e53e3e;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            cursor: pointer;
        }

        input[type="reset"]:hover {
            background-color: #c53030;
        }
    </style>
</head>

<body>

<div class="form-container">
    <h2>Registration Form</h2>

    <!-- IMPORTANT: enctype added -->
    <form action="${pageContext.request.contextPath}/fileupload"
          method="post"
          enctype="multipart/form-data">

        <label>Name :</label>
        <input type="text" name="name">

        <label>Surname :</label>
        <input type="text" name="surname">

        <label>Age :</label>
        <input type="text" name="age">

        <label>Gender :</label>
        <div class="radio-group">
            <input type="radio" name="gender" value="Male"> Male
            <input type="radio" name="gender" value="Female"> Female
        </div>

        <label>Phone Number :</label>
        <input type="tel" name="number">

        <label>Email :</label>
        <input type="email" name="email">

        <label>Password :</label>
        <input type="password" name="password">

        <label>City :</label>
        <input type="text" name="address.city">

        <label>PinCode :</label>
        <input type="number" name="address.pinCode">

        <!-- ✅ FILE UPLOAD ADDED -->
        <label>Upload Profile Picture :</label>
        <input type="file" name="profileImage">

        <div class="btn-group">
            <input type="submit" value="Submit">
            <input type="reset" value="Reset">
        </div>

    </form>
</div>

</body>
</html>
