<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.User" %>
<%@ page session="true" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%> 

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ShopEase - User Dashboard</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

    <style>
        .navbar {
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }

        .navbar-nav .nav-link {
            font-weight: 500;
            transition: color 0.3s, background-color 0.3s;
        }

        .navbar-nav .nav-link:hover {
            background-color: rgba(255, 255, 255, 0.2);
            border-radius: 8px;
            color: #fff;
        }

        .navbar-brand {
            font-size: 1.8rem;
        }

        .navbar-text strong {
            text-transform: capitalize;
        }

        .btn-outline-light:hover {
            background-color: #fff;
            color: #0d6efd;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="user_dashboard.jsp"><i class="bi bi-bag-check"></i> ShopEase</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#userNavbar" aria-controls="userNavbar" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="userNavbar">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link" href="products.jsp"><i class="bi bi-shop me-1"></i>Products</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="myOrders.jsp"><i class="bi bi-receipt me-1"></i>My Orders</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="cart.jsp"><i class="bi bi-cart4 me-1"></i>My Cart</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="editProfile.jsp"><i class="bi bi-person-lines-fill me-1"></i>My Profile</a>
                </li>
            </ul>
            <span class="navbar-text text-white me-3">
                Welcome, <strong><%= user.getName() %></strong>
            </span>
            <a class="btn btn-outline-light" href="logout.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a>
        </div>
    </div>
</nav>
