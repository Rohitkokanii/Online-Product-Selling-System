<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.model.Product" %>
<%@ page import="com.dao.ProductDAO" %>
<%@ page import="com.model.Category" %>
<%@ include file="/includes/header_admin.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Products</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <style>
        .card-img-top {
            height: 200px;
            object-fit: cover;
        }
        .card-body {
            min-height: 200px;
        }
    </style>
</head>
<body>
<div class="container mt-4">
    <h3 class="text-center mb-4">Product Catalog</h3>

    <div class="d-flex justify-content-end mb-3">
        <button class="btn btn-success" data-bs-toggle="modal" data-bs-target="#addProductModal">+ Add Product</button>
    </div>

    <div class="row">
        <%
            ProductDAO dao = new ProductDAO();
            List<Product> list = dao.getAllProducts();
            if (list == null || list.isEmpty()) {
        %>
            <div class="col-12">
                <div class="alert alert-warning text-center">No products available.</div>
            </div>
        <%
            } else {
                for (Product p : list) {
        %>
        <div class="col-md-4 mb-4">
            <div class="card h-100 shadow-sm">
                <img src="<%= p.getImagePath() != null ? p.getImagePath() : "images/default-product.jpg" %>" class="card-img-top" alt="Product Image">
                <div class="card-body">
                    <h5 class="card-title"><%= p.getProductName() %></h5>
                    <p class="card-text text-muted">₹ <%= p.getPrice() %></p>
                    <p class="card-text"><%= p.getDescription() %></p>
                    <p class="card-text"><small class="text-muted">Category: <%= p.getCategory() != null ? p.getCategory().getCategoryName() : "Uncategorized" %></small></p>
                </div>
                <div class="card-footer bg-transparent d-flex justify-content-between">
                    <button class="btn btn-sm btn-primary" 
                            onclick="fillEditModal('<%= p.getProductCode() %>', '<%= p.getProductName() %>', '<%= p.getDescription() %>', <%= p.getPrice() %>, '<%= p.getImagePath() %>')"
                            data-bs-toggle="modal" data-bs-target="#editProductModal">Edit</button>
                    <a href="DeleteProductServlet?code=<%= p.getProductCode() %>" 
                       class="btn btn-sm btn-danger"
                       onclick="return confirm('Delete <%= p.getProductName() %>?');">Delete</a>
                </div>
            </div>
        </div>
        <%
                }
            }
        %>
    </div>
</div>

<!-- Add Product Modal -->
<div class="modal fade" id="addProductModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog">
    <form action="${pageContext.request.contextPath}/AddProductServlet" method="post" enctype="multipart/form-data" class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Add Product</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-3">
          <label>Product Name</label>
          <input type="text" name="name" class="form-control" required>
        </div>
        <div class="mb-3">
          <label>Description</label>
          <textarea name="description" class="form-control"></textarea>
        </div>
        <div class="mb-3">
          <label>Price</label>
          <input type="number" step="0.01" name="price" class="form-control" required>
        </div>
        <div class="mb-3">
          <label>Category ID</label>
          <input type="number" name="categoryId" class="form-control" required>
        </div>
        <div class="mb-3">
          <label>Product Image</label>
          <input type="text" name="imagePath" class="form-control" placeholder="e.g. images/product1.jpg">
        </div>
      </div>
      <div class="modal-footer">
        <button type="submit" class="btn btn-success">Add</button>
      </div>
    </form>
  </div>
</div>

<!-- Edit Product Modal -->
<div class="modal fade" id="editProductModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog">
    <form action="EditProductServlet" method="post" enctype="multipart/form-data" class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Edit Product</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <input type="hidden" name="code" id="editCode">
        <div class="mb-3">
          <label>Product Name</label>
          <input type="text" name="name" id="editName" class="form-control" required>
        </div>
        <div class="mb-3">
          <label>Description</label>
          <textarea name="description" id="editDescription" class="form-control"></textarea>
        </div>
        <div class="mb-3">
          <label>Price</label>
          <input type="number" step="0.01" name="price" id="editPrice" class="form-control" required>
        </div>
        <div class="mb-3">
          <label>Change Image (optional)</label>
          <input type="file" name="image" class="form-control">
        </div>
        <input type="hidden" name="existingImagePath" id="editImagePath">
      </div>
      <div class="modal-footer">
        <button type="submit" class="btn btn-primary">Update</button>
      </div>
    </form>
  </div>
</div>

<script>
function fillEditModal(code, name, desc, price, imagePath) {
    document.getElementById('editCode').value = code;
    document.getElementById('editName').value = name;
    document.getElementById('editDescription').value = desc;
    document.getElementById('editPrice').value = price;
    document.getElementById('editImagePath').value = imagePath;
}
</script>
</body>
</html>
