<%@page import="com.pack1.ProductBean"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.pack1.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Listing</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: #f5f7fa;
    }
    .card-custom {
        border-radius: 12px;
    }
    table th, table td {
        vertical-align: middle;
    }
</style>

</head>
<body>

<div class="container py-5">

    <%
        CustomerBean cbean=(CustomerBean)session.getAttribute("CustomerBean");
        ArrayList<ProductBean> prods= (ArrayList<ProductBean>) session.getAttribute("Products");
        String msg=(String)request.getAttribute("msg");
    %>

    <div class="mb-4">
        <h3 class="text-primary">Hello, <%= cbean.getFirstName() %> 👋</h3>
        <% if(msg != null) { %>
            <div class="alert alert-info"><%= msg %></div>
        <% } %>
    </div>

    <div class="card shadow-sm card-custom p-3">
        <% if(prods==null || prods.size()==0) { %>
            <p class="text-center text-muted">Product inventory is empty.</p>
        <% } else { %>
            <div class="table-responsive">
                <table class="table table-striped table-hover align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>Code</th>
                            <th>Name</th>
                            <th>Company</th>
                            <th>Price</th>
                            <th>Quantity</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (ProductBean pb : prods) {
                        %>
                            <tr>
                                <td><%= pb.getProductCode() %></td>
                                <td><%= pb.getProductName() %></td>
                                <td><%= pb.getProductCompany() %></td>
                                <td>₹<%= pb.getProductPrice() %></td>
                                <td><%= pb.getProductQuantity() %></td>
                                <td>
                                    <a href="buy?pcode=<%= pb.getProductCode() %>" class="btn btn-sm btn-success">Buy</a>
                                </td>
                            </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        <% } %>
    </div>

    <div class="mt-4 text-end">
        <a href="logout" class="btn btn-outline-secondary fw-semibold">Logout</a>
    </div>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>