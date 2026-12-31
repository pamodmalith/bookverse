package org.pamod.bookverse.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import org.pamod.bookverse.listener.AppStartupListener;
import org.pamod.bookverse.model.Announcement;
import org.pamod.bookverse.model.Member;
import org.pamod.bookverse.model.Reservation;
import org.pamod.bookverse.service.LibraryService;

/**
 * Single Front Controller servlet handling all /app/* requests.
 * Keeps routing and authentication logic out of JSP views (MVC).
 */
@WebServlet("/app/*")
public class FrontController extends HttpServlet {

    public static final String USER_ATTR = "currentUser";
    public static final String REMEMBER_COOKIE = "bookverseRememberUser";
    private static final int REMEMBER_MAX_AGE_SECONDS = 7 * 24 * 60 * 60;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = getNormalizedPath(req);

        switch (path) {
            case "/":
                if (getCurrentUser(req) != null) {
                    resp.sendRedirect(req.getContextPath() + "/app/home");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/app/login");
                }
                break;

            case "/login":
                if (getCurrentUser(req) != null) {
                    resp.sendRedirect(req.getContextPath() + "/app/home");
                    return;
                }
                forward(req, resp, "/WEB-INF/views/login.jsp");
                break;

            case "/logout":
                handleLogout(req, resp);
                break;

            case "/home":
                showHome(req, resp);
                break;

            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Route not found: /app" + path);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = getNormalizedPath(req);

        switch (path) {
            case "/login":
                handleLogin(req, resp);
                break;

            case "/logout":
                handleLogout(req, resp);
                break;

            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND, "POST route not found: /app" + path);
                break;
        }
    }

    private void handleLogin(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String rememberMe = req.getParameter("rememberMe");

        String trimmedUser = (username == null) ? "" : username.trim();
        if (trimmedUser.isEmpty() || password == null || password.isEmpty()) {
            req.setAttribute("errorMessage", "Please enter both your username and password.");
            req.setAttribute("enteredUsername", trimmedUser);
            forward(req, resp, "/WEB-INF/views/login.jsp");
            return;
        }

        Member member = getLibraryService().authenticate(trimmedUser, password);
        if (member == null) {
            req.setAttribute("errorMessage", "Invalid username or password. Please try again.");
            req.setAttribute("enteredUsername", trimmedUser);
            forward(req, resp, "/WEB-INF/views/login.jsp");
            return;
        }

        // Replace any existing session to avoid carrying over old session state
        HttpSession oldSession = req.getSession(false);
        if (oldSession != null) {
            oldSession.invalidate();
        }
        HttpSession session = req.getSession(true);
        session.setAttribute(USER_ATTR, member);

        // Remember-me cookie stores only the username (never the password)
        saveOrClearRememberCookie(req, resp, member.getUsername(), "on".equals(rememberMe));

        resp.sendRedirect(req.getContextPath() + "/app/home");
    }

    private void handleLogout(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        HttpSession session = req.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        resp.sendRedirect(req.getContextPath() + "/app/login?loggedOut=1");
    }

    private void showHome(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        LibraryService service = getLibraryService();
        Member currentUser = getCurrentUser(req);

        List<Announcement> allAnnouncements = service.getAllAnnouncements();
        int previewSize = Math.min(3, allAnnouncements.size());
        List<Reservation> myActive = service.getActiveReservationsByMember(currentUser.getId());

        req.setAttribute("totalBooks", service.getTotalBookCount());
        req.setAttribute("availableBooks", service.getAvailableBookCount());
        req.setAttribute("myActiveCount", myActive.size());
        req.setAttribute("announcementCount", allAnnouncements.size());
        req.setAttribute("recentAnnouncements", allAnnouncements.subList(0, previewSize));

        forward(req, resp, "/WEB-INF/views/home.jsp");
    }

    private void saveOrClearRememberCookie(HttpServletRequest req, HttpServletResponse resp,
                                           String username, boolean remember) {
        String cookiePath = req.getContextPath().isEmpty() ? "/" : req.getContextPath();
        Cookie cookie = new Cookie(REMEMBER_COOKIE, remember ? username : "");
        cookie.setHttpOnly(true);
        cookie.setPath(cookiePath);
        cookie.setMaxAge(remember ? REMEMBER_MAX_AGE_SECONDS : 0);
        resp.addCookie(cookie);
    }

    private LibraryService getLibraryService() {
        return (LibraryService) getServletContext().getAttribute(AppStartupListener.SERVICE_ATTR);
    }

    private Member getCurrentUser(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        return (session == null) ? null : (Member) session.getAttribute(USER_ATTR);
    }

    private String getNormalizedPath(HttpServletRequest req) {
        String path = req.getPathInfo();
        return (path == null || path.isEmpty()) ? "/" : path;
    }

    private void forward(HttpServletRequest req, HttpServletResponse resp, String viewPath)
            throws ServletException, IOException {
        req.getRequestDispatcher(viewPath).forward(req, resp);
    }
}
