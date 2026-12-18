package servlets;

import dao.UserDAO;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;

public class AppStartupListener implements ServletContextListener {
    @Override
    public void contextInitialized(ServletContextEvent event) {
        try {
            UserDAO.initialize();
            new UserDAO().seedOrganizer(System.getenv("EVENTRA_ORGANIZER_NAME"),
                    System.getenv("EVENTRA_ORGANIZER_EMAIL"), System.getenv("EVENTRA_ORGANIZER_PASSWORD"));
        } catch (Exception e) {
            throw new IllegalStateException("Eventra database initialization failed", e);
        }
    }
}
