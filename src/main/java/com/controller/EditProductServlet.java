package com.controller;

import java.io.File;
import java.io.IOException;

import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;

import com.dao.ProductDAO;
import com.dao.CategoryDAO;
import com.model.Product;
import com.model.Category;

@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
                 maxFileSize = 1024 * 1024 * 10,       // 10MB
                 maxRequestSize = 1024 * 1024 * 50)    // 50MB
public class EditProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String UPLOAD_DIR = "images";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int code = Integer.parseInt(request.getParameter("code"));
        String name = request.getParameter("name");
        String desc = request.getParameter("description");
        float price = Float.parseFloat(request.getParameter("price"));
        String existingImagePath = request.getParameter("existingImagePath");

        // Handle image upload
        Part imagePart = request.getPart("image");
        String imagePath = existingImagePath;

        if (imagePart != null && imagePart.getSize() > 0) {
            String fileName = System.currentTimeMillis() + "_" + imagePart.getSubmittedFileName();
            String appPath = request.getServletContext().getRealPath("");
            String uploadPath = appPath + File.separator + UPLOAD_DIR;

            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            imagePart.write(uploadPath + File.separator + fileName);
            imagePath = UPLOAD_DIR + "/" + fileName;
        }

        ProductDAO dao = new ProductDAO();
        Product product = dao.getProductById(code);
        if (product != null) {
            product.setProductName(name);
            product.setDescription(desc);
            product.setPrice(price);
            product.setImagePath(imagePath);
            dao.updateProduct(product);
        }

        response.sendRedirect("products");
    }
}
