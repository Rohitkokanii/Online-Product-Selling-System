<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.User" %>
<%@ page session="true" %>
<%-- 
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%> --%>

<%@ include file="/includes/unav.jsp" %>

<div class="container-fluid bg-primary text-white text-center py-5">
    <h1 class="display-4">Welcome, <%= user.getName() %>!</h1>
    <p class="lead">Explore your personalized dashboard and enjoy shopping with ShopEase</p>
    <a href="products.jsp" class="btn btn-warning btn-lg mt-3">Start Shopping</a>
    <a href="logout.jsp" class="btn btn-outline-light btn-lg mt-3 ms-3">Logout</a>
</div>

<div class="container py-5">
    <div class="row text-center">
        <div class="col-md-4 mb-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <i class="bi bi-bag-check-fill display-4 text-primary mb-3"></i>
                    <h5 class="card-title">Browse Products</h5>
                    <p class="card-text">Explore thousands of products in our catalog.</p>
                    <a href="products.jsp" class="btn btn-sm btn-outline-primary">View Products</a>
                </div>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <i class="bi bi-receipt-cutoff display-4 text-success mb-3"></i>
                    <h5 class="card-title">My Orders</h5>
                    <p class="card-text">Track and manage your recent purchases.</p>
                    <a href="myOrders.jsp" class="btn btn-sm btn-outline-success">View Orders</a>
                </div>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <i class="bi bi-person-circle display-4 text-warning mb-3"></i>
                    <h5 class="card-title">My Profile</h5>
                    <p class="card-text">Update your personal information and preferences.</p>
                    <a href="editProfile.jsp" class="btn btn-sm btn-outline-warning">Edit Profile</a>
                </div>
            </div>
        </div>
    </div>

    <div class="row text-center">
        <div class="col-md-6 mb-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <i class="bi bi-cart4 display-4 text-danger mb-3"></i>
                    <h5 class="card-title">My Cart</h5>
                    <p class="card-text">View and manage items in your shopping cart.</p>
                    <a href="cart.jsp" class="btn btn-sm btn-outline-danger">Go to Cart</a>
                </div>
            </div>
        </div>

        <div class="col-md-6 mb-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <i class="bi bi-box-arrow-right display-4 text-dark mb-3"></i>
                    <h5 class="card-title">Logout</h5>
                    <p class="card-text">Click here to securely logout of your account.</p>
                    <a href="logout.jsp" class="btn btn-sm btn-outline-dark">Logout</a>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="/includes/footer.jsp" %>
