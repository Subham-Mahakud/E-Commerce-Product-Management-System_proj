<%@page import="com.pack1.ProductBean"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Product</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex justify-content-center align-items-center vh-100">

    <div class="card shadow p-4 rounded-4" style="width: 420px;">
        <%
            AdminBean abean = (AdminBean) session.getAttribute("AdminBean");
            ProductBean pbean = (ProductBean) request.getAttribute("pbitem");
        %>

        <h4 class="text-center text-primary fw-bold mb-3">
            Hello, <%= abean.getAdminFname() %> 👋  
        </h4>
        <p class="text-center text-muted mb-4">Please edit product details below</p>

        <form action="update" method="post">
            <input type="hidden" name="pcode" value="<%= pbean.getProductCode() %>">

            <div class="mb-3">
                <label for="pname" class="form-label fw-semibold">Product Name</label>
                <input type="text" id="pname" name="pname" class="form-control" 
                       value="<%= pbean.getProductName() %>" readonly>
            </div>

            <div class="mb-3">
                <label for="price" class="form-label fw-semibold">Product Price</label>
                <input type="text" id="price" name="price" class="form-control" 
                       placeholder="<%= pbean.getProductPrice() %>">
            </div>

            <div class="mb-3">
                <label for="pqty" class="form-label fw-semibold">Product Quantity</label>
                <input type="text" id="pqty" name="pqty" class="form-control" 
                       placeholder="<%= pbean.getProductQuantity() %>">
            </div>

            <button type="submit" class="btn btn-success w-100 fw-semibold">Update Product</button>
        </form>

        <hr class="my-4">

        <div class="d-grid gap-2">
            <a href="view1" class="btn btn-outline-primary fw-semibold">View Products</a>
            <a href="logout" class="btn btn-outline-secondary fw-semibold">Logout</a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
