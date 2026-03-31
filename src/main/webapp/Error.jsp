<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Action Message</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(to right, #ffecd2, #fcb69f);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }
    .card-custom {
        border-radius: 12px;
    }
</style>

</head>
<body>

<div class="card shadow p-4 card-custom text-center" style="width: 450px;">
    <h4 class="text-danger mb-3">Action Not Allowed</h4>

    <p class="mb-3">
        <%
            String msg = (String) request.getAttribute("msg");
            response.sendError(405, msg); // keeps your original logic
        %>
        <!-- Uncomment next line if you want to display msg inside page -->
        <!--<%= msg %>-->
    </p>

    <div class="d-grid gap-2">
        <a href="AddProduct.html" class="btn btn-outline-primary">Add Product</a>
        <a href="view1" class="btn btn-outline-success">View Product</a>
        <a href="logout" class="btn btn-outline-danger">Logout</a>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>