<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Updated</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex justify-content-center align-items-center vh-100">

    <div class="card shadow p-4 text-center rounded-4" style="width: 420px;">
        <%
            AdminBean abean = (AdminBean) session.getAttribute("AdminBean");
            String data = (String) request.getAttribute("msg");
        %>

        <h3 class="text-success fw-bold mb-3">Hello, <%= abean.getAdminFname() %> 👋</h3>
        <p class="text-muted mb-4"><%= data %></p>

        <div class="d-grid gap-2">
            <a href="AddProduct.html" class="btn btn-outline-primary fw-semibold">Add Product</a>
            <a href="view1" class="btn btn-outline-success fw-semibold">View Products</a>
            <a href="logout" class="btn btn-outline-danger fw-semibold">Logout</a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
