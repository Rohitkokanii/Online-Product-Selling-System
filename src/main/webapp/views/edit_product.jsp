<%@ page import="java.util.*, com.model.Product, com.model.Category" %>
<%@ include file="/includes/header_admin.jsp" %>

<%
    Product product = (Product) request.getAttribute("product");
    List<Category> categories = (List<Category>) request.getAttribute("categories");
%>

<div class="container mt-4">
    <h4>Edit Product</h4>
    <form action="ProductServlet" method="post">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="id" value="<%= product.getProductCode() %>">

        <div class="mb-3">
            <label>Name:</label>
            <input type="text" name="name" value="<%= product.getName() %>" class="form-control" required>
        </div>

        <div class="mb-3">
            <label>Category:</label>
            <select name="category" class="form-control" required>
                <% for (Category c : categories) {
                    String selected = (product.getCategory().getId() == c.getId()) ? "selected" : "";
                %>
                    <option value="<%= c.getId() %>" <%= selected %>><%= c.getName() %></option>
                <% } %>
            </select>
        </div>

        <div class="mb-3">
            <label>Description:</label>
            <textarea name="description" class="form-control" required><%= product.getDescription() %></textarea>
        </div>

        <div class="mb-3">
            <label>Price:</label>
            <input type="number" step="0.01" name="price" value="<%= product.getPrice() %>" class="form-control" required>
        </div>


        <button type="submit" class="btn btn-primary">Update Product</button>
    </form>
</div>
