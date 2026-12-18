package servlets;

import dao.UserDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

public class LoginServlet extends HttpServlet {
    private final UserDAO dao = new UserDAO();

    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }

    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String role = req.getParameter("role");
        if (!User.GENERAL_USER.equals(role) && !User.ORGANIZER.equals(role)) role = User.GENERAL_USER;
        try {
            User user = dao.authenticate(value(req.getParameter("email")), value(req.getParameter("password")), role);
            if (user == null) {
                req.setAttribute("errorMessage", "Email, password, or selected role is incorrect.");
                req.getRequestDispatcher("/login.jsp").forward(req, resp);
                return;
            }
            HttpSession old = req.getSession(false);
            if (old != null) old.invalidate();
            HttpSession session = req.getSession(true);
            req.changeSessionId();
            session.setAttribute("user", user);
            resp.sendRedirect(req.getContextPath() + (user.isOrganizer() ? "/organizer-dashboard" : "/dashboard"));
        } catch (Exception e) {
            throw new ServletException("Unable to sign in", e);
        }
    }
    private String value(String s) { return s == null ? "" : s; }
}
