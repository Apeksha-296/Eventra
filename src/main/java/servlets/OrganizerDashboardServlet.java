package servlets;

import dao.UserDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

public class OrganizerDashboardServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        if (user == null || !user.isOrganizer()) { resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Organizer access required"); return; }
        try {
            req.setAttribute("registrations", new UserDAO().registrationsFor(0, true));
            req.getRequestDispatcher("/organizer-dashboard.jsp").forward(req, resp);
        } catch (Exception e) { throw new ServletException("Unable to load organizer dashboard", e); }
    }
}
