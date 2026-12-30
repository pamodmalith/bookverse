package org.pamod.bookverse.listener;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import java.util.logging.Level;
import java.util.logging.Logger;
import org.pamod.bookverse.service.DataStore;
import org.pamod.bookverse.service.LibraryService;

/**
 * Loads the in-memory sample data once when the web application deploys
 * and stores LibraryService in application scope for all requests to share.
 */
@WebListener
public class AppStartupListener implements ServletContextListener {

    public static final String SERVICE_ATTR = "libraryService";
    private static final Logger LOGGER = Logger.getLogger(AppStartupListener.class.getName());

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        ServletContext context = sce.getServletContext();
        DataStore dataStore = new DataStore();
        LibraryService service = new LibraryService(dataStore);

        // Shared across all users via applicationScope.libraryService
        context.setAttribute(SERVICE_ATTR, service);

        String libraryName = context.getInitParameter("libraryName");
        if (libraryName == null || libraryName.isBlank()) {
            libraryName = "BookVerse";
        }

        LOGGER.log(Level.INFO,
                "[{0}] Sample data loaded once at startup: {1} books, {2} members, {3} reservations, {4} announcements.",
                new Object[]{
                        libraryName,
                        service.getTotalBookCount(),
                        service.getMemberCount(),
                        service.getReservationCount(),
                        service.getAnnouncementCount()
                });
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        sce.getServletContext().removeAttribute(SERVICE_ATTR);
        LOGGER.info("[BookVerse] Application stopped; libraryService removed from application scope.");
    }
}
