<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Product</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: linear-gradient(135deg, #667eea, #764ba2);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .container {
            background: white;
            padding: 40px;
            border-radius: 12px;
            width: 400px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }

        label {
            font-weight: bold;
            display: block;
            margin-top: 15px;
        }

        input[type="text"],
        input[type="number"],
        textarea {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        textarea {
            resize: none;
            height: 80px;
        }

        .btn-group {
            margin-top: 25px;
            display: flex;
            justify-content: space-between;
        }

        .btn {
            padding: 10px 18px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            transition: 0.3s;
        }

        .add-btn {
            background-color: #28a745;
            color: white;
        }

        .add-btn:hover {
            background-color: #218838;
        }

        .back-btn {
            background-color: #dc3545;
            color: white;
        }

        .back-btn:hover {
            background-color: #c82333;
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Update Product</h2>

    <form action="${pageContext.request.contextPath}/update-product/${pro.proId}" method="post">

        <label>Product Name</label>
        <input type="text" name="ProName" placeholder="Enter product name" value="${pro.proName}" required />

        <label>Description</label>
        <textarea name="ProDesc" placeholder="Enter product description" required>${pro.proDesc}</textarea>

        <label>Price</label>
        <input type="number" name="Price" step="0.01" placeholder="Enter price" value="${pro.price}" required />

        <div class="btn-group">
            <button type="submit" class="btn add-btn">Add Product</button>
            <button type="button" class="btn back-btn" onclick="history.back()">Back</button>
        </div>

    </form>
</div>

</body>
</html>
