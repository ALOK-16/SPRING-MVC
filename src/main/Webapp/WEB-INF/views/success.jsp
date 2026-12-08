<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Form View</title>
</head>
<body>
<h1>Welcome, ${user.name}</h1>
<h3>Your Surname is, ${user.surname}</h3>
<h3>Your Age is, ${user.age}</h3>
<h3>Your Gender is, ${user.gender}</h3>
<h3>Your Number is, ${user.number}</h3>
<h3>Your Email is, ${user.email}</h3>
<h3>Your Password is, ${user.password}</h3>
<h3>Your City is, ${user.address.city}</h3>
<h3>Your PinCode is, ${user.address.pinCode}</h3>



</body>
</html>
