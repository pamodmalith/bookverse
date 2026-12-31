package org.pamod.bookverse.filter;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import org.pamod.bookverse.controller.FrontController;
import org.pamod.bookverse.model.Member;

/**
 * Intercepting Filter protecting all /app/* routes.
 * Redirects unauthenticated users to login and blocks members from librarian-only routes.
 */
@WebFilter("/app/*")
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        String path = req.getPathInfo();
        if (path == null) {
            path = "/";
        }

        if (isPublicPath(path)) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        Member currentUser = (session == null)
                ? null
                : (Member) session.getAttribute(FrontController.USER_ATTR);

        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/app/login?authRequired=1");
            return;
        }

        // Prevent browser back button from showing cached protected pages after logout
        resp.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        resp.setHeader("Pragma", "no-cache");
        resp.setDateHeader("Expires", 0);

        if (isLibrarianOnlyPath(path) && !"LIBRARIAN".equals(currentUser.getRole())) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "Only librarians are allowed to access this page.");
            return;
        }

        chain.doFilter(request, response);
    }

    private boolean isPublicPath(String path) {
        return "/".equals(path)
                || "/login".equals(path)
                || "/register".equals(path)
                || "/logout".equals(path);
    }

    private boolean isLibrarianOnlyPath(String path) {
        return path.startsWith("/manage-books") || "/announcements/add".equals(path);
    }
}
