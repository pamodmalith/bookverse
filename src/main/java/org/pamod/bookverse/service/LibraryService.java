package org.pamod.bookverse.service;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;
import org.pamod.bookverse.model.Announcement;
import org.pamod.bookverse.model.Book;
import org.pamod.bookverse.model.Member;
import org.pamod.bookverse.model.Reservation;

/**
 * Provides library operations on top of the in-memory DataStore.
 * Methods are synchronized because one service instance is shared in application scope.
 */
public class LibraryService {

    private final DataStore dataStore;

    public LibraryService(DataStore dataStore) {
        this.dataStore = dataStore;
    }

    // ---- Books ----

    public synchronized List<Book> getAllBooks() {
        return new ArrayList<>(dataStore.getBooks());
    }

    public synchronized Book getBookById(int id) {
        for (Book book : dataStore.getBooks()) {
            if (book.getId() == id) {
                return book;
            }
        }
        return null;
    }

    public synchronized List<String> getAllCategories() {
        Set<String> categories = new TreeSet<>();
        for (Book book : dataStore.getBooks()) {
            if (book.getCategory() != null && !book.getCategory().isBlank()) {
                categories.add(book.getCategory());
            }
        }
        return new ArrayList<>(categories);
    }

    public synchronized List<Book> searchBooks(String query, String[] categories) {
        String trimmedQuery = (query == null) ? "" : query.trim().toLowerCase();
        Set<String> selectedCategories = (categories == null || categories.length == 0)
                ? Collections.emptySet()
                : new HashSet<>(Arrays.asList(categories));

        List<Book> matches = new ArrayList<>();
        for (Book book : dataStore.getBooks()) {
            boolean matchesQuery = trimmedQuery.isEmpty()
                    || containsIgnoreCase(book.getTitle(), trimmedQuery)
                    || containsIgnoreCase(book.getAuthor(), trimmedQuery)
                    || containsIgnoreCase(book.getIsbn(), trimmedQuery);

            boolean matchesCategory = selectedCategories.isEmpty()
                    || selectedCategories.contains(book.getCategory());

            if (matchesQuery && matchesCategory) {
                matches.add(book);
            }
        }
        return matches;
    }

    public synchronized void addBook(Book book) {
        book.setId(dataStore.nextBookId());
        if (book.getTotalCopies() < 1) {
            book.setTotalCopies(1);
        }
        if (book.getAvailableCopies() < 0) {
            book.setAvailableCopies(0);
        }
        if (book.getAvailableCopies() > book.getTotalCopies()) {
            book.setAvailableCopies(book.getTotalCopies());
        }
        book.setStatus(book.getAvailableCopies() > 0 ? "AVAILABLE" : "RESERVED");
        dataStore.getBooks().add(book);
    }

    public synchronized boolean hasActiveReservations(int bookId) {
        for (Reservation r : dataStore.getReservations()) {
            if (r.getBookId() == bookId
                    && ("RESERVED".equals(r.getStatus()) || "BORROWED".equals(r.getStatus()))) {
                return true;
            }
        }
        return false;
    }

    public synchronized boolean removeBook(int bookId) {
        // Keep books that still have active reservations or loans
        if (hasActiveReservations(bookId)) {
            return false;
        }
        return dataStore.getBooks().removeIf(book -> book.getId() == bookId);
    }

    // ---- Members & authentication ----

    public synchronized Member authenticate(String username, String password) {
        if (username == null || password == null) {
            return null;
        }
        for (Member member : dataStore.getMembers()) {
            if (member.getUsername().equalsIgnoreCase(username.trim())
                    && member.getPassword().equals(password)) {
                return member;
            }
        }
        return null;
    }

    public synchronized Member findMemberById(int id) {
        for (Member member : dataStore.getMembers()) {
            if (member.getId() == id) {
                return member;
            }
        }
        return null;
    }

    public synchronized Member findMemberByUsername(String username) {
        if (username == null) {
            return null;
        }
        for (Member member : dataStore.getMembers()) {
            if (member.getUsername().equalsIgnoreCase(username.trim())) {
                return member;
            }
        }
        return null;
    }

    public synchronized boolean isUsernameTaken(String username) {
        return findMemberByUsername(username) != null;
    }

    public synchronized void registerMember(Member member) {
        member.setId(dataStore.nextMemberId());
        member.setRole("MEMBER");
        if (member.getJoinedDate() == null || member.getJoinedDate().isBlank()) {
            member.setJoinedDate(LocalDate.now().toString());
        }
        dataStore.getMembers().add(member);
    }

    // ---- Reservations & reading history ----

    public synchronized List<Reservation> getAllReservations() {
        return new ArrayList<>(dataStore.getReservations());
    }

    public synchronized List<Reservation> getActiveReservationsByMember(int memberId) {
        List<Reservation> result = new ArrayList<>();
        for (Reservation r : dataStore.getReservations()) {
            if (r.getMemberId() == memberId
                    && ("RESERVED".equals(r.getStatus()) || "BORROWED".equals(r.getStatus()))) {
                result.add(r);
            }
        }
        return result;
    }

    public synchronized List<Reservation> getHistoryByMember(int memberId) {
        List<Reservation> result = new ArrayList<>();
        for (Reservation r : dataStore.getReservations()) {
            if (r.getMemberId() == memberId
                    && ("RETURNED".equals(r.getStatus()) || "CANCELLED".equals(r.getStatus()))) {
                result.add(r);
            }
        }
        return result;
    }

    public synchronized boolean reserveBook(int memberId, int bookId) {
        Member member = findMemberById(memberId);
        Book book = getBookById(bookId);
        if (member == null || book == null || book.getAvailableCopies() <= 0) {
            return false;
        }

        // Prevent the same member from reserving a book they already hold
        for (Reservation existing : dataStore.getReservations()) {
            if (existing.getMemberId() == memberId
                    && existing.getBookId() == bookId
                    && ("RESERVED".equals(existing.getStatus()) || "BORROWED".equals(existing.getStatus()))) {
                return false;
            }
        }

        book.setAvailableCopies(book.getAvailableCopies() - 1);
        if (book.getAvailableCopies() == 0) {
            book.setStatus("RESERVED");
        }

        LocalDate today = LocalDate.now();
        Reservation reservation = new Reservation(
                dataStore.nextReservationId(),
                member.getId(),
                member.getFullName(),
                book.getId(),
                book.getTitle(),
                "RESERVED",
                today.toString(),
                today.plusDays(7).toString(),
                ""
        );
        dataStore.getReservations().add(0, reservation);
        return true;
    }

    public synchronized boolean cancelReservation(int reservationId, int memberId) {
        for (Reservation reservation : dataStore.getReservations()) {
            if (reservation.getId() == reservationId
                    && reservation.getMemberId() == memberId
                    && "RESERVED".equals(reservation.getStatus())) {
                reservation.setStatus("CANCELLED");
                reservation.setDueDate("");

                Book book = getBookById(reservation.getBookId());
                if (book != null) {
                    book.setAvailableCopies(Math.min(book.getTotalCopies(), book.getAvailableCopies() + 1));
                    if (book.getAvailableCopies() > 0) {
                        book.setStatus("AVAILABLE");
                    }
                }
                return true;
            }
        }
        return false;
    }

    // ---- Announcements ----

    public synchronized List<Announcement> getAllAnnouncements() {
        return new ArrayList<>(dataStore.getAnnouncements());
    }

    public synchronized void addAnnouncement(Announcement announcement) {
        announcement.setId(dataStore.nextAnnouncementId());
        if (announcement.getPostedDate() == null || announcement.getPostedDate().isBlank()) {
            announcement.setPostedDate(LocalDate.now().toString());
        }
        if (announcement.getPriority() == null || announcement.getPriority().isBlank()) {
            announcement.setPriority("NORMAL");
        }
        // Insert at index 0 so the newest announcement appears first
        dataStore.getAnnouncements().add(0, announcement);
    }

    // ---- Summary counts for dashboard display ----

    public synchronized int getTotalBookCount() {
        return dataStore.getBooks().size();
    }

    public synchronized int getAvailableBookCount() {
        int count = 0;
        for (Book book : dataStore.getBooks()) {
            if (book.getAvailableCopies() > 0) {
                count++;
            }
        }
        return count;
    }

    public synchronized int getMemberCount() {
        return dataStore.getMembers().size();
    }

    public synchronized int getReservationCount() {
        return dataStore.getReservations().size();
    }

    public synchronized int getAnnouncementCount() {
        return dataStore.getAnnouncements().size();
    }

    private boolean containsIgnoreCase(String value, String lowerQuery) {
        return value != null && value.toLowerCase().contains(lowerQuery);
    }
}
