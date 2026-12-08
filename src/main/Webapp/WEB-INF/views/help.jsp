<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Form</title>
  <link rel="stylesheet" href="<c:url value='/resources/css/style.css'/>" />
  <script src="<c:url value='/resources/js/script.js'/>"></script>
<body>

<form action="${pageContext.request.contextPath}/actiondone" method="post">
    <label for="name">Name :</label>
    <input type="text" id="name" name="name"><br><br>

    <label for="surname">Surname :</label>
    <input type="text" id="surname" name="surname"><br><br>

    <label for="age">Age :</label>
    <input type="text" id="age" name="age"><br><br>

    <label>Gender :</label>
    <input type="radio" name="gender" value="Male"> Male
    <input type="radio" name="gender" value="Female"> Female<br><br>

    <label for="number">Phone Number :</label>
    <input type="tel" id="number" name="number"><br><br>

    <label for="email">Email :</label>
    <input type="email" id="email" name="email"><br><br>

    <label for="password">Password :</label>
    <input type="password" id="password" name="password"><br><br>

    <label for="city">City :</label>
        <input type="text" id="city" name="address.city"><br><br>

        <label for="pincode">PinCode :</label>
            <input type="number" id="pincode" name="address.pinCode"><br><br>

    <input type="submit" value="Submit">
    <input type="reset" value="Reset">

</form>

</body>
</html>
