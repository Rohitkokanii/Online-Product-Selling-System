package com.controller;

import com.dao.UserDAO;
import com.model.User;
import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

/*@WebServlet("/LoginServlet")*/
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO userDAO = new UserDAO();
        User user = userDAO.getUserByEmail(email);

        if (user != null && BCrypt.checkpw(password, user.getPassword())) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            if ("admin".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect("views/admin_dashboard.jsp");
            } else {
                response.sendRedirect("views/dashboard.jsp");
            }

        } else {
            // Login failed — show error
            request.setAttribute("error", "Invalid email or password");
            request.getRequestDispatcher("views/login.jsp").forward(request, response);
        }
    }
}
