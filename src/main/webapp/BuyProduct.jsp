<%@page import="com.pack1.CustomerBean"%>
<%@page import="com.pack1.ProductBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Purchase Product</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(to right, #74ebd5, #ACB6E5);
    }
    .card-custom {
        border-radius: 12px;
    }
    .form-label {
        font-weight: 500;
    }
</style>

</head>
<body>
<%
		CustomerBean cb=(CustomerBean)session.getAttribute("CustomerBean");
		ProductBean pbean=(ProductBean)request.getAttribute("product");
	%>

<div class="container d-flex justify-content-center align-items-center vh-100">

    <div class="card shadow p-4 card-custom" style="width: 450px;">

        <h3 class="text-center text-primary mb-4">Hello, <%= cb.getFirstName() %> 👋</h3>

        <form action="update2" method="post">
            <input type="hidden" name="pcode" value="<%= pbean.getProductCode() %>">

            <div class="mb-3">
                <label for="pname" class="form-label">Product Name</label>
                <input type="text" id="pname" name="pname" value="<%= pbean.getProductName() %>" class="form-control" readonly>
            </div>

            <div class="mb-3">
                <label for="pCompany" class="form-label">Product Company Name</label>
                <input type="text" id="pCompany" name="pCompany" value="<%= pbean.getProductCompany() %>" class="form-control" readonly>
            </div>

            <div class="mb-3">
                <label for="price" class="form-label">Product Price</label>
                <input type="text" id="price" name="price" value="<%= pbean.getProductPrice() %>" class="form-control" readonly>
            </div>

            <div class="mb-3">
                <label for="pqty" class="form-label">Product Company Name</label>
                <input type="text" id="pqty" name="pqty" value="<%= pbean.getProductQuantity() %> products available" class="form-control" readonly>
            </div>

            <div class="mb-3">
                <label for="preq" class="form-label">Enter Product Quantity You Want to Purchase</label>
                <input type="number" min="1" id="preq" name="preq" placeholder="Enter no of quantity" class="form-control" required>
            </div>

            <button type="submit" class="btn btn-success w-100">Buy</button>
        </form>

        <div class="mt-3 text-center">
            <a href="logout" class="btn btn-outline-secondary me-2">Logout</a>
            <a href="view2" class="btn btn-outline-primary">View Products</a>
        </div>

    </div>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>