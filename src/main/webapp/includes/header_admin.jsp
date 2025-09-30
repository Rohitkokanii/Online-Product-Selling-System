<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.User" %>
<%@ page session="true" %>
<%@ page import="com.model.User" %>
<%
    User admin = (User) session.getAttribute("user");
    if (admin == null || !"admin".equalsIgnoreCase(admin.getRole())) {
        response.sendRedirect("../admin_login.jsp");
        return;
    }
%>


<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ShopEase - Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .navbar {
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        .navbar-nav .nav-link:hover {
            background-color: rgba(255, 255, 255, 0.15);
            border-radius: 8px;
        }

        .navbar-brand {
            font-size: 1.6rem;
        }

        .btn-logout:hover {
            background-color: #fff;
            color: #dc3545;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-danger">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="admin_dashboard.jsp"><i class="bi bi-speedometer2"></i> Admin Panel</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNavbar">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="adminNavbar">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">

                <li class="nav-item">
                    <a class="nav-link" href="view_products.jsp"><i class="bi bi-box-seam"></i> Products</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="add_product.jsp"><i class="bi bi-plus-circle"></i> Add Product</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="view_orders.jsp"><i class="bi bi-card-checklist"></i> Orders</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="manage_users.jsp"><i class="bi bi-people"></i> Users</a>
                </li>
            </ul>

            <span class="navbar-text text-white me-3">
                Welcome, <strong><%= admin.getName() %></strong>
            </span>
            <a href="../logout.jsp" class="btn btn-outline-light btn-sm btn-logout">
                <i class="bi bi-box-arrow-right"></i> Logout
            </a>
        </div>
    </div>
</nav>
