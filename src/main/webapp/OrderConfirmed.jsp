<%@page import="com.pack1.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Purchase Summary</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: linear-gradient(to right, #74ebd5, #ACB6E5);
}

.card-custom {
	border-radius: 12px;
}
</style>

</head>
<body>
	<%
		CustomerBean cb=(CustomerBean)session.getAttribute("CustomerBean");
		double price=(Double)request.getAttribute("price");
		String msg=(String)request.getAttribute("msg");
	%>

	<div
		class="container d-flex justify-content-center align-items-center vh-100">

		<div class="card shadow p-4 card-custom text-center"
			style="width: 450px;">

			<h5 class="text-primary mb-3">
				Hello,
				<%= cb.getFirstName() %>
				👋
			</h5>

			<% if(msg != null) { %>
			<div class="alert alert-info"><%= msg %></div>
			<% } %>

			<p class="fs-5">
				Your total cost is <strong>₹<%= price %></strong>
			</p>

			<div class="mt-4 d-grid gap-2">
				<a href="logout" class="btn btn-outline-secondary">Logout</a> <a
					href="view2" class="btn btn-outline-primary">View Products</a> <a
					href="CustomerHome.jsp" class="btn btn-outline-success">Go to
					Home Page</a>
			</div>

		</div>

	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>