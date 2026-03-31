<%@page import="java.util.Iterator"%>
<%@page import="com.pack1.ProductBean"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Products</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <div class="container mt-5">
        <%
            AdminBean bean = (AdminBean) session.getAttribute("AdminBean");
            ArrayList<ProductBean> products = (ArrayList<ProductBean>) session.getAttribute("ProductList");
        %>

        <div class="card shadow p-4 rounded-4">
            <h3 class="text-center text-primary fw-bold mb-3">
                Hello, <%= bean.getAdminFname() %> 👋
            </h3>
            <p class="text-center text-muted mb-4">Here are your product details</p>

            <%
                if (products == null || products.size() == 0) {
            %>
                <div class="alert alert-warning text-center" role="alert">
                    🛒 Product inventory is empty.
                </div>
            <%
                } else {
            %>
                <div class="table-responsive">
                    <table class="table table-striped table-hover align-middle text-center">
                        <thead class="table-primary">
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
                                for (ProductBean pb : products) {
                            %>
                                <tr>
                                    <td><%= pb.getProductCode() %></td>
                                    <td><%= pb.getProductName() %></td>
                                    <td><%= pb.getProductCompany() %></td>
                                    <td>₹<%= pb.getProductPrice() %></td>
                                    <td><%= pb.getProductQuantity() %></td>
                                    <td>
                                        <a href="edit?pcode=<%= pb.getProductCode() %>" class="btn btn-sm btn-outline-success">Edit</a>
                                        <a href="delete?pcode=<%= pb.getProductCode() %>" class="btn btn-sm btn-outline-danger ms-1">Delete</a>
                                    </td>
                                </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            <%
                }
            %>

            <div class="d-flex justify-content-center mt-4 gap-3">
                <a href="AddProduct.html" class="btn btn-outline-primary fw-semibold">Add Product</a>
                <a href="logout" class="btn btn-outline-secondary fw-semibold">Logout</a>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
