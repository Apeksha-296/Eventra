package servlets;

import dao.UserDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Set;

public class EventRegistrationServlet extends HttpServlet {
    private static final Set<String> EVENTS = Set.of("Tech Conference 2026", "Wedding Celebration", "Startup Pitch Fest",
            "Music Concert", "College Cultural Fest", "Birthday Bash", "Art Exhibition", "Food Carnival",
            "Sports Tournament", "New Year Celebration");
    private static final Set<String> PAYMENTS = Set.of("UPI", "Credit Card", "Debit Card", "Net Banking", "Wallet", "Cash at Venue");

    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        if (user == null || user.isOrganizer()) { resp.sendRedirect(req.getContextPath() + "/login?role=GENERAL_USER"); return; }
        String event = req.getParameter("eventName"), payment = req.getParameter("paymentOption");
        if (!EVENTS.contains(event) || !PAYMENTS.contains(payment)) { resp.sendError(400, "Choose a valid event and payment option."); return; }
        try {
            new UserDAO().createRegistration(user.getId(), event, payment);
            resp.sendRedirect(req.getContextPath() + "/dashboard?registered=1");
        } catch (Exception e) { throw new ServletException("Unable to save registration", e); }
    }
}
