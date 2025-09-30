package com.controller;

import com.dao.ProductDAO;
import com.dao.CategoryDAO;
import com.model.Category;
import com.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

/*@WebServlet("/AddProductServlet")*/
public class AddProductServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form data with null checks
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String priceStr = request.getParameter("price");
        String categoryIdStr = request.getParameter("categoryId");
        String imagePath = request.getParameter("imagePath");

        // Validate required fields
        if (name == null || name.trim().isEmpty() ||
            description == null || description.trim().isEmpty() ||
            priceStr == null || priceStr.trim().isEmpty() ||
            categoryIdStr == null || categoryIdStr.trim().isEmpty() ||
            imagePath == null || imagePath.trim().isEmpty()) {

            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("views/add_product.jsp").forward(request, response);
            return;
        }

        float price = 0.0f;
        int categoryId = 0;

        try {
            price = Float.parseFloat(priceStr.trim());
            categoryId = Integer.parseInt(categoryIdStr.trim());
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid number format for price or category.");
            request.getRequestDispatcher("views/add_product.jsp").forward(request, response);
            return;
        }

        // Get category object
        CategoryDAO categoryDAO = new CategoryDAO();
        Category category = categoryDAO.getCategoryById(categoryId);

        if (category == null) {
            request.setAttribute("error", "Invalid category selected.");
            request.getRequestDispatcher("views/add_product.jsp").forward(request, response);
            return;
        }

        // Create product
        Product product = new Product();
        product.setProductName(name.trim());
        product.setDescription(description.trim());
        product.setPrice(price);
        product.setCategory(category);
        product.setImagePath(imagePath.trim());

        // Save to DB
        ProductDAO productDAO = new ProductDAO();
        productDAO.addProduct(product);

        // Redirect
        response.sendRedirect("views/view_products.jsp");
    }
}
