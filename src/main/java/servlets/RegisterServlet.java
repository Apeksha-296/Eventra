package servlets;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

public class RegisterServlet extends HttpServlet {
    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String name = value(req.getParameter("name"));
        String email = value(req.getParameter("email"));
        String phone = value(req.getParameter("phone"));
        String password = value(req.getParameter("password"));
        if (name.isBlank() || email.isBlank() || password.length() < 8 || password.length() > 200) {
            req.setAttribute("errorMessage", "Enter your name and email, and use a password of at least 8 characters.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }
        try {
            if (new UserDAO().registerGeneral(name, email, phone, password)) {
                resp.sendRedirect(req.getContextPath() + "/login?role=GENERAL_USER&registered=1");
            } else {
                req.setAttribute("errorMessage", "Could not create the account. That email may already be registered.");
                req.getRequestDispatcher("/register.jsp").forward(req, resp);
            }
        } catch (java.sql.SQLException e) {
            req.setAttribute("errorMessage", "Could not create the account. That email may already be registered.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
        }
    }
    private String value(String s) { return s == null ? "" : s; }
}
