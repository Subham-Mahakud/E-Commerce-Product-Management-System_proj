<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex justify-content-center align-items-center vh-100">

    <div class="card shadow p-4 rounded-4 text-center" style="width: 400px;">
        <%
            AdminBean abean = (AdminBean) session.getAttribute("AdminBean");
            String data = (String) request.getAttribute("msg");
        %>
        <h4 class="text-primary fw-bold mb-3">
            Hello, <%= abean.getAdminFname() %> 👋
        </h4>
        <p class="text-muted mb-4"><%= data %></p>

        <div class="d-grid gap-3">
            <a href="AddProduct.jsp" class="btn btn-outline-primary fw-semibold">Add Product</a>
            <a href="view1" class="btn btn-outline-success fw-semibold">View Product</a>
            <a href="logout" class="btn btn-outline-danger fw-semibold">Logout</a>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
