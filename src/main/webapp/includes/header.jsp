<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Online Product Selling System</title>
    <!-- Bootstrap CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .navbar-brand {
            font-weight: bold;
            color: #ffffff !important;
        }
        .navbar-custom {
            background: linear-gradient(to right, #6a11cb, #2575fc);
        }
        .nav-link {
            color: #ffffff !important;
            transition: 0.3s;
        }
        .nav-link:hover {
            color: #ffc107 !important;
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-custom">
  <div class="container-fluid">
    <a class="navbar-brand" href="home.jsp">ShopEase</a>
    <button class="navbar-toggler bg-light" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon text-white"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="home.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="/OnlineStore/views/products.jsp">Products</a></li>
        <li class="nav-item"><a class="nav-link" href="/OnlineStore/views/login.jsp">Login</a></li>
        <li class="nav-item"><a class="nav-link" href="/OnlineStore/views/register.jsp">Register</a></li>
        <li class="nav-item"><a class="nav-link" href="/OnlineStore/views/contact.jsp">Contact</a></li>
      </ul>
    </div>
  </div>
</nav>
