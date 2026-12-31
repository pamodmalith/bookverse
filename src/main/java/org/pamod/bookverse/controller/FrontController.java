package org.pamod.bookverse.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Pattern;
import org.pamod.bookverse.listener.AppStartupListener;
import org.pamod.bookverse.model.Announcement;
import org.pamod.bookverse.model.Book;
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
    private static final Pattern FULL_NAME_PATTERN = Pattern.compile("^[A-Za-z][A-Za-z .'-]{1,60}$");
    private static final Pattern EMAIL_PATTERN = Pattern.compile("^[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(\\.[A-Za-z0-9-]+)*\\.[A-Za-z]{2,}$");
    private static final Pattern USERNAME_PATTERN = Pattern.compile("^[A-Za-z0-9_]{3,20}$");
    private static final Pattern PHONE_PATTERN = Pattern.compile("^[0-9+() -]{7,20}$");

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

            case "/register":
                if (getCurrentUser(req) != null) {
                    resp.sendRedirect(req.getContextPath() + "/app/home");
                    return;
                }
                forward(req, resp, "/WEB-INF/views/register.jsp");
                break;

            case "/logout":
                handleLogout(req, resp);
                break;

            case "/home":
                showHome(req, resp);
                break;

            case "/catalogue":
                showCatalogue(req, resp);
                break;

            case "/book":
                showBookDetails(req, resp);
                break;

            case "/reservations":
                showReservations(req, resp);
                break;

            case "/history":
                showHistory(req, resp);
                break;

            case "/announcements":
                showAnnouncements(req, resp);
                break;

            case "/manage-books":
                showManageBooks(req, resp);
                break;

            case "/request-info":
                showRequestInfo(req, resp);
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

            case "/register":
                handleRegister(req, resp);
                break;

            case "/logout":
                handleLogout(req, resp);
                break;

            case "/reservations/create":
                handleReserveBook(req, resp);
                break;

            case "/reservations/cancel":
                handleCancelReservation(req, resp);
                break;

            case "/announcements/add":
                handleAddAnnouncement(req, resp);
                break;

            case "/manage-books/add":
                handleAddBook(req, resp);
                break;

            case "/manage-books/remove":
                handleRemoveBook(req, resp);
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

    private void handleRegister(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String fullName = trimOrEmpty(req.getParameter("fullName"));
        String email = trimOrEmpty(req.getParameter("email"));
        String username = trimOrEmpty(req.getParameter("username"));
        String phone = trimOrEmpty(req.getParameter("phone"));
        String password = (req.getParameter("password") == null) ? "" : req.getParameter("password");
        String confirmPassword = (req.getParameter("confirmPassword") == null)
                ? "" : req.getParameter("confirmPassword");

        LibraryService service = getLibraryService();
        Map<String, String> fieldErrors = new LinkedHashMap<>();

        if (fullName.isEmpty()) {
            fieldErrors.put("fullName", "Full name is required.");
        } else if (!FULL_NAME_PATTERN.matcher(fullName).matches()) {
            fieldErrors.put("fullName", "Enter a valid name using letters, spaces, dots, hyphens, or apostrophes.");
        }

        if (email.isEmpty()) {
            fieldErrors.put("email", "Email address is required.");
        } else if (!EMAIL_PATTERN.matcher(email).matches()) {
            fieldErrors.put("email", "Enter a valid email address (for example, name@example.com).");
        }

        if (username.isEmpty()) {
            fieldErrors.put("username", "Username is required.");
        } else if (!USERNAME_PATTERN.matcher(username).matches()) {
            fieldErrors.put("username", "Use 3 to 20 letters, numbers, or underscores.");
        } else if (service.isUsernameTaken(username)) {
            fieldErrors.put("username", "That username is already taken. Please choose another.");
        }

        if (phone.isEmpty()) {
            fieldErrors.put("phone", "Phone number is required.");
        } else if (!PHONE_PATTERN.matcher(phone).matches()) {
            fieldErrors.put("phone", "Enter a valid phone number (7 to 20 digits/symbols).");
        }

        if (password.length() < 6) {
            fieldErrors.put("password", "Password must be at least 6 characters long.");
        }

        if (confirmPassword.isEmpty()) {
            fieldErrors.put("confirmPassword", "Please confirm your password.");
        } else if (!password.equals(confirmPassword)) {
            fieldErrors.put("confirmPassword", "Passwords do not match.");
        }

        if (!fieldErrors.isEmpty()) {
            // Keep non-sensitive typed values so the user does not have to re-type the form
            Map<String, String> formValues = new LinkedHashMap<>();
            formValues.put("fullName", fullName);
            formValues.put("email", email);
            formValues.put("username", username);
            formValues.put("phone", phone);

            req.setAttribute("fieldErrors", fieldErrors);
            req.setAttribute("formValues", formValues);
            forward(req, resp, "/WEB-INF/views/register.jsp");
            return;
        }

        // Explicitly construct and save the Member so role/id cannot be tampered with via request params
        Member member = new Member();
        member.setFullName(fullName);
        member.setEmail(email);
        member.setUsername(username);
        member.setPhone(phone);
        member.setPassword(password);
        service.registerMember(member);

        req.setAttribute("registeredId", member.getId());
        req.setAttribute("registeredDate", member.getJoinedDate());

        // Forward (not redirect) so registerConfirm.jsp can populate its bean with jsp:setProperty property="*"
        forward(req, resp, "/WEB-INF/views/registerConfirm.jsp");
    }

    private String trimOrEmpty(String value) {
        return (value == null) ? "" : value.trim();
    }

    private void showHome(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        LibraryService service = getLibraryService();
        Member currentUser = getCurrentUser(req);

        List<Book> allBooks = service.getAllBooks();
        int featuredSize = Math.min(4, allBooks.size());
        List<Announcement> allAnnouncements = service.getAllAnnouncements();
        int previewSize = Math.min(3, allAnnouncements.size());
        List<Reservation> myActive = service.getActiveReservationsByMember(currentUser.getId());

        req.setAttribute("totalBooks", allBooks.size());
        req.setAttribute("availableBooks", service.getAvailableBookCount());
        req.setAttribute("myActiveCount", myActive.size());
        req.setAttribute("announcementCount", allAnnouncements.size());
        req.setAttribute("featuredBooks", allBooks.subList(0, featuredSize));
        req.setAttribute("recentAnnouncements", allAnnouncements.subList(0, previewSize));

        forward(req, resp, "/WEB-INF/views/home.jsp");
    }

    private void showCatalogue(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        LibraryService service = getLibraryService();
        String query = trimOrEmpty(req.getParameter("q"));
        String[] selectedCategories = req.getParameterValues("category");

        List<String> allCategories = service.getAllCategories();
        List<Book> matchingBooks = service.searchBooks(query, selectedCategories);

        // Map of checked categories lets EL keep checkboxes selected using the [] operator
        Map<String, Boolean> selectedCategoryMap = new LinkedHashMap<>();
        if (selectedCategories != null) {
            for (String category : selectedCategories) {
                selectedCategoryMap.put(category, Boolean.TRUE);
            }
        }

        req.setAttribute("books", matchingBooks);
        req.setAttribute("categories", allCategories);
        req.setAttribute("selectedCategoryMap", selectedCategoryMap);
        req.setAttribute("searchQuery", query);
        req.setAttribute("resultCount", matchingBooks.size());
        req.setAttribute("totalCount", service.getTotalBookCount());

        forward(req, resp, "/WEB-INF/views/catalogue.jsp");
    }

    private void showBookDetails(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String idParam = req.getParameter("id");
        int bookId;
        try {
            bookId = Integer.parseInt(idParam);
        } catch (NumberFormatException e) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid book ID.");
            return;
        }

        Book book = getLibraryService().getBookById(bookId);
        if (book == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Book not found for ID: " + bookId);
            return;
        }

        Member currentUser = getCurrentUser(req);
        boolean alreadyHeld = false;
        if (currentUser != null) {
            for (Reservation active : getLibraryService().getActiveReservationsByMember(currentUser.getId())) {
                if (active.getBookId() == bookId) {
                    alreadyHeld = true;
                    break;
                }
            }
        }

        req.setAttribute("book", book);
        req.setAttribute("alreadyHeld", alreadyHeld);
        forward(req, resp, "/WEB-INF/views/bookDetails.jsp");
    }

    private void showReservations(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Member currentUser = getCurrentUser(req);
        // Only return records belonging to the signed-in member
        List<Reservation> activeRecords = getLibraryService().getActiveReservationsByMember(currentUser.getId());
        req.setAttribute("activeRecords", activeRecords);
        forward(req, resp, "/WEB-INF/views/reservations.jsp");
    }

    private void showHistory(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Member currentUser = getCurrentUser(req);
        List<Reservation> historyRecords = getLibraryService().getHistoryByMember(currentUser.getId());
        req.setAttribute("historyRecords", historyRecords);
        forward(req, resp, "/WEB-INF/views/history.jsp");
    }

    private void handleReserveBook(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        Integer bookId = parseId(req.getParameter("bookId"));
        if (bookId == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid book ID.");
            return;
        }

        Member currentUser = getCurrentUser(req);
        boolean reserved = getLibraryService().reserveBook(currentUser.getId(), bookId);
        if (reserved) {
            resp.sendRedirect(req.getContextPath() + "/app/reservations?reserved=1");
        } else {
            resp.sendRedirect(req.getContextPath() + "/app/book?id=" + bookId + "&reserveError=1");
        }
    }

    private void handleCancelReservation(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        Integer reservationId = parseId(req.getParameter("reservationId"));
        if (reservationId == null) {
            resp.sendRedirect(req.getContextPath() + "/app/reservations?cancelError=1");
            return;
        }

        Member currentUser = getCurrentUser(req);
        // Service verifies both ownership (memberId) and RESERVED status before cancelling
        boolean cancelled = getLibraryService().cancelReservation(reservationId, currentUser.getId());
        if (cancelled) {
            resp.sendRedirect(req.getContextPath() + "/app/reservations?cancelled=1");
        } else {
            resp.sendRedirect(req.getContextPath() + "/app/reservations?cancelError=1");
        }
    }

    private void showAnnouncements(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("announcements", getLibraryService().getAllAnnouncements());
        forward(req, resp, "/WEB-INF/views/announcements.jsp");
    }

    private void handleAddAnnouncement(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String title = trimOrEmpty(req.getParameter("title"));
        String message = trimOrEmpty(req.getParameter("message"));
        String priority = trimOrEmpty(req.getParameter("priority")).toUpperCase();
        if (!"IMPORTANT".equals(priority)) {
            priority = "NORMAL";
        }

        Map<String, String> noticeErrors = new LinkedHashMap<>();
        if (title.length() < 3 || title.length() > 100) {
            noticeErrors.put("title", "Title must be between 3 and 100 characters.");
        }
        if (message.length() < 5 || message.length() > 500) {
            noticeErrors.put("message", "Message must be between 5 and 500 characters.");
        }

        LibraryService service = getLibraryService();
        if (!noticeErrors.isEmpty()) {
            Map<String, String> noticeValues = new LinkedHashMap<>();
            noticeValues.put("title", title);
            noticeValues.put("message", message);
            noticeValues.put("priority", priority);

            req.setAttribute("noticeErrors", noticeErrors);
            req.setAttribute("noticeValues", noticeValues);
            req.setAttribute("announcements", service.getAllAnnouncements());
            forward(req, resp, "/WEB-INF/views/announcements.jsp");
            return;
        }

        Member currentUser = getCurrentUser(req);
        Announcement announcement = new Announcement();
        announcement.setTitle(title);
        announcement.setMessage(message);
        announcement.setPriority(priority);
        announcement.setPostedBy(currentUser.getFullName());
        service.addAnnouncement(announcement);

        resp.sendRedirect(req.getContextPath() + "/app/announcements?added=1");
    }

    private void showManageBooks(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        LibraryService service = getLibraryService();
        req.setAttribute("books", service.getAllBooks());
        req.setAttribute("categories", service.getAllCategories());
        forward(req, resp, "/WEB-INF/views/manageBooks.jsp");
    }

    private void handleAddBook(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String title = trimOrEmpty(req.getParameter("title"));
        String author = trimOrEmpty(req.getParameter("author"));
        String category = trimOrEmpty(req.getParameter("category"));
        String isbn = trimOrEmpty(req.getParameter("isbn"));
        String yearRaw = trimOrEmpty(req.getParameter("publicationYear"));
        String copiesRaw = trimOrEmpty(req.getParameter("totalCopies"));
        String description = trimOrEmpty(req.getParameter("description"));

        Map<String, String> bookErrors = new LinkedHashMap<>();
        if (title.isEmpty()) {
            bookErrors.put("title", "Title is required.");
        }
        if (author.isEmpty()) {
            bookErrors.put("author", "Author is required.");
        }
        if (category.isEmpty()) {
            bookErrors.put("category", "Category is required.");
        }
        if (isbn.isEmpty()) {
            bookErrors.put("isbn", "ISBN is required.");
        }

        Integer year = parseId(yearRaw);
        if (year == null || year < 1450 || year > 2100) {
            bookErrors.put("publicationYear", "Enter a valid year between 1450 and 2100.");
        }

        Integer copies = parseId(copiesRaw);
        if (copies == null || copies < 1 || copies > 100) {
            bookErrors.put("totalCopies", "Enter a valid copy count between 1 and 100.");
        }

        if (description.isEmpty()) {
            bookErrors.put("description", "A short description is required.");
        }

        LibraryService service = getLibraryService();
        if (!bookErrors.isEmpty()) {
            Map<String, String> bookValues = new LinkedHashMap<>();
            bookValues.put("title", title);
            bookValues.put("author", author);
            bookValues.put("category", category);
            bookValues.put("isbn", isbn);
            bookValues.put("publicationYear", yearRaw);
            bookValues.put("totalCopies", copiesRaw);
            bookValues.put("description", description);

            req.setAttribute("bookErrors", bookErrors);
            req.setAttribute("bookValues", bookValues);
            req.setAttribute("books", service.getAllBooks());
            req.setAttribute("categories", service.getAllCategories());
            forward(req, resp, "/WEB-INF/views/manageBooks.jsp");
            return;
        }

        Book book = new Book();
        book.setTitle(title);
        book.setAuthor(author);
        book.setCategory(category);
        book.setIsbn(isbn);
        book.setPublicationYear(year);
        book.setTotalCopies(copies);
        book.setAvailableCopies(copies);
        book.setDescription(description);
        service.addBook(book);

        resp.sendRedirect(req.getContextPath() + "/app/manage-books?added=1");
    }

    private void handleRemoveBook(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        Integer bookId = parseId(req.getParameter("bookId"));
        if (bookId == null) {
            resp.sendRedirect(req.getContextPath() + "/app/manage-books?removeError=1");
            return;
        }

        LibraryService service = getLibraryService();
        if (service.hasActiveReservations(bookId)) {
            resp.sendRedirect(req.getContextPath() + "/app/manage-books?removeError=active");
            return;
        }

        boolean removed = service.removeBook(bookId);
        if (removed) {
            resp.sendRedirect(req.getContextPath() + "/app/manage-books?removed=1");
        } else {
            resp.sendRedirect(req.getContextPath() + "/app/manage-books?removeError=1");
        }
    }

    private void showRequestInfo(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        LibraryService service = getLibraryService();
        req.setAttribute("requestAuditNote", "Loaded by FrontController.showRequestInfo()");
        req.setAttribute("bookCount", service.getTotalBookCount());
        req.setAttribute("memberCount", service.getMemberCount());
        forward(req, resp, "/WEB-INF/views/requestInfo.jsp");
    }

    private Integer parseId(String raw) {
        try {
            return Integer.parseInt(raw);
        } catch (NumberFormatException e) {
            return null;
        }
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
