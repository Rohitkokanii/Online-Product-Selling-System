package com.controller;

import com.dao.CategoryDAO;
import com.dao.ProductDAO;
import com.model.Category;
import com.model.Product;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/*@WebServlet("/ProductServlet")*/
public class ProductServlet extends HttpServlet {
  private ProductDAO productDAO;
  private CategoryDAO categoryDAO;

  public void init() {
    productDAO = new ProductDAO();
    categoryDAO = new CategoryDAO();
  }

  protected void doGet(HttpServletRequest req, HttpServletResponse res)
      throws ServletException, IOException {
    String action = req.getParameter("action");

    if ("delete".equals(action)) {
      int code = Integer.parseInt(req.getParameter("id"));
      productDAO.deleteProduct(code);
      res.sendRedirect("ProductServlet");
      return;
    }

    if ("edit".equals(action)) {
      int code = Integer.parseInt(req.getParameter("id"));
      Product p = productDAO.getProductById(code);
      List<Category> cats = categoryDAO.getAllCategories();
      req.setAttribute("product", p);
      req.setAttribute("categories", cats);
      req.getRequestDispatcher("edit_product.jsp").forward(req, res);
      return;
    }

    List<Product> products = productDAO.getAllProducts();
    req.setAttribute("products", products);
    req.getRequestDispatcher("view_products.jsp").forward(req, res);
  }

  protected void doPost(HttpServletRequest req, HttpServletResponse res)
      throws ServletException, IOException {
    String action = req.getParameter("action");
    String productName = req.getParameter("productName");
    String description = req.getParameter("description");
    float price = Float.parseFloat(req.getParameter("price"));
    String name = req.getParameter("name");
    int categoryId = Integer.parseInt(req.getParameter("category"));
    Category cat = categoryDAO.getCategoryById(categoryId);

    if ("add".equals(action)) {
      Product p = new Product(productName, description, price, cat);
      productDAO.addProduct(p);
    } else if ("update".equals(action)) {
      int code = Integer.parseInt(req.getParameter("productCode"));
      Product p = new Product(productName, description, price, cat);
      p.setProductCode(code);
      productDAO.updateProduct(p);
    }

    res.sendRedirect("ProductServlet");
  }
}
