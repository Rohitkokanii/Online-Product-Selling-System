<%@ page import="java.util.*, com.model.Category" %>
<%@ include file="/includes/header_admin.jsp" %>

<%
    List<Category> categories = new com.dao.CategoryDAO().getAllCategories();
%>

<div class="container mt-4">
    <h4>Add Product</h4>
    <form action="${pageContext.request.contextPath}/ProductServlet" method="post">
        <input type="hidden" name="action" value="add">

        <div class="mb-3">
            <label>Name:</label>
            <input type="text" name="name" class="form-control" required>
        </div>

        <div class="mb-3">
            <label>Category:</label>
            <select name="category" class="form-control" required>
                <option value="">-- Select Category --</option>
                <% for (Category c : categories) { %>
                    <option value="<%= c.getId() %>"><%= c.getName() %></option>
                <% } %>
            </select>
        </div>

        <div class="mb-3">
            <label>Description:</label>
            <textarea name="description" class="form-control" required></textarea>
        </div>

        <div class="mb-3">
            <label>Price:</label>
            <input type="number" step="0.01" name="price" class="form-control" required>
        </div>

        <div class="mb-3">
            <label>Stock:</label>
            <input type="number" name="stock" class="form-control" required>
        </div>

        <button type="submit" class="btn btn-success">Add Product</button>
    </form>
</div>
