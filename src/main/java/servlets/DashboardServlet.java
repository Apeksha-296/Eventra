package servlets;

import dao.UserDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

public class DashboardServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/login?role=GENERAL_USER"); return; }
        if (user.isOrganizer()) { resp.sendRedirect(req.getContextPath() + "/organizer-dashboard"); return; }
        try {
            req.setAttribute("registrations", new UserDAO().registrationsFor(user.getId(), false));
            req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
        } catch (Exception e) { throw new ServletException("Unable to load your registrations", e); }
    }
}
