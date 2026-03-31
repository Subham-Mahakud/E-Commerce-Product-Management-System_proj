<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Logout</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex justify-content-center align-items-center vh-100">
    <%
        session.invalidate();
    %>

    <div class="card shadow p-4 text-center rounded-4" style="width: 400px;">
        <h3 class="text-success fw-bold mb-3">Logout Successful ✅</h3>
        <p class="text-muted mb-4">You have been logged out successfully.</p>
        <div class="d-grid">
            <a href="index.html" class="btn btn-primary fw-semibold">Back to Home</a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
