<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/includes/header.jsp" %>

<div class="container-fluid bg-primary text-white text-center py-5">
    <h1 class="display-4">Welcome to ShopEase</h1>
    <p class="lead">Find the best products at unbeatable prices</p>
    <a href="products.jsp" class="btn btn-warning btn-lg mt-3">Start Shopping</a>
</div>

<div class="container py-5">
    <div class="row text-center">
        <div class="col-md-4 mb-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <i class="bi bi-bag-check-fill display-4 text-primary mb-3"></i>
                    <h5 class="card-title">Wide Range</h5>
                    <p class="card-text">Thousands of curated products to explore and buy.</p>
                </div>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <i class="bi bi-shield-lock-fill display-4 text-success mb-3"></i>
                    <h5 class="card-title">Secure Payments</h5>
                    <p class="card-text">Your transactions are safe with our encrypted system.</p>
                </div>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <i class="bi bi-truck display-4 text-warning mb-3"></i>
                    <h5 class="card-title">Fast Delivery</h5>
                    <p class="card-text">Swift and reliable delivery to your doorstep.</p>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="/includes/footer.jsp" %>
