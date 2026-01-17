<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
    <title>Edit Product</title>
</head>
<body>

<h2>Edit Product</h2>

<form action="${pageContext.request.contextPath}/updateProduct" method="post">

    <input type="hidden" name="id" value="${product.id}" />

    Name:
    <input type="text" name="name" value="${product.name}" /><br><br>

    Price:
    <input type="number" name="price" value="${product.price}" /><br><br>

    Quantity:
    <input type="number" name="quantity" value="${product.quantity}" /><br><br>

    Description:
    <input type="text" name="description" value="${product.description}" /><br><br>

    <input type="submit" value="Update Product" />

</form>

</body>
</html>
