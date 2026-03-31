<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Product</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex justify-content-center align-items-center vh-100">

    <div class="card shadow p-4 rounded-4 text-center" style="width: 400px;">
        <%
            AdminBean abean = (AdminBean) session.getAttribute("AdminBean");
            String data = (String) request.getAttribute("msg");
        %>

        <h4 class="text-danger fw-bold mb-3">
            Hello, <%= abean.getAdminFname() %> 👋
        </h4>

        <% if (data != null) { %>
            <div class="alert alert-info mb-4"><%= data %></div>
        <% } %>

        <form action="deleteProduct" method="post" class="text-start">
            <div class="mb-3">
                <label for="pcode" class="form-label fw-semibold">Product Code</label>
                <input type="text" class="form-control" id="pcode" name="pcode" placeholder="Enter product code" required>
            </div>

            <button type="submit" class="btn btn-danger w-100 fw-semibold">Delete Product</button>
        </form>

        <hr class="my-4">

        <div class="d-grid gap-2">
            <a href="AddProduct.jsp" class="btn btn-outline-primary fw-semibold">Add Product</a>
            <a href="view1" class="btn btn-outline-success fw-semibold">View Product</a>
            <a href="logout" class="btn btn-outline-secondary fw-semibold">Logout</a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
