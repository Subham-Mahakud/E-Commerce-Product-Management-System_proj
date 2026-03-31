<%@page import="com.pack1.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(to right, #36d1dc, #5b86e5);
    }
</style>

</head>

<body>

<div class="container d-flex justify-content-center align-items-center vh-100">

    <div class="card shadow-lg p-4 text-center" style="width: 400px; border-radius: 15px;">
        
        <h3 class="mb-3 text-primary">Dashboard</h3>

        <p class="fs-5">
            <% 
                CustomerBean cbean=(CustomerBean)session.getAttribute("CustomerBean");
                out.println("Welcome, "+cbean.getFirstName()+"<br><br>");
            %>
        </p>

        <div class="d-grid gap-2">
            <a href="view2" class="btn btn-success">View Products</a>
            <a href="logout" class="btn btn-danger">Logout</a>
        </div>

    </div>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>