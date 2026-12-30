package org.pamod.bookverse.service;

import java.util.ArrayList;
import java.util.List;
import org.pamod.bookverse.model.Announcement;
import org.pamod.bookverse.model.Book;
import org.pamod.bookverse.model.Member;
import org.pamod.bookverse.model.Reservation;

/**
 * Holds all in-memory collections and sample seed data for BookVerse.
 * Created once at startup by AppStartupListener (no database used).
 */
public class DataStore {

    private final List<Book> books = new ArrayList<>();
    private final List<Member> members = new ArrayList<>();
    private final List<Reservation> reservations = new ArrayList<>();
    private final List<Announcement> announcements = new ArrayList<>();

    private int nextBookId = 1;
    private int nextMemberId = 1;
    private int nextReservationId = 1;
    private int nextAnnouncementId = 1;

    public DataStore() {
        seedBooks();
        seedMembers();
        seedReservations();
        seedAnnouncements();
    }

    private void seedBooks() {
        books.add(new Book(nextBookId++, "Clean Code", "Robert C. Martin", "Programming",
                "978-0132350884", 2008,
                "Practical habits and principles for writing readable, maintainable software.",
                "AVAILABLE", 3, 3));
        books.add(new Book(nextBookId++, "Effective Java", "Joshua Bloch", "Programming",
                "978-0134685991", 2018,
                "Best practices covering core Java design patterns, generics, and APIs.",
                "BORROWED", 1, 0));
        books.add(new Book(nextBookId++, "Head First Servlets and JSP", "Bryan Basham", "Programming",
                "978-0596516680", 2008,
                "Visual guide to servlets, JSP, EL, JSTL, filters, and web containers.",
                "AVAILABLE", 2, 2));
        books.add(new Book(nextBookId++, "The Pragmatic Programmer", "David Thomas", "Programming",
                "978-0135957059", 2019,
                "Timeless advice for software developers on craftsmanship and problem solving.",
                "RESERVED", 1, 0));
        books.add(new Book(nextBookId++, "Dune", "Frank Herbert", "Fiction",
                "978-0441172719", 1965,
                "Epic science-fiction saga set on the desert planet Arrakis.",
                "AVAILABLE", 3, 3));
        books.add(new Book(nextBookId++, "1984", "George Orwell", "Fiction",
                "978-0451524935", 1949,
                "Classic dystopian novel exploring surveillance and truth.",
                "AVAILABLE", 2, 2));
        books.add(new Book(nextBookId++, "A Brief History of Time", "Stephen Hawking", "Science",
                "978-0553380163", 1988,
                "Accessible overview of cosmology, black holes, and the nature of time.",
                "AVAILABLE", 2, 2));
        books.add(new Book(nextBookId++, "The Selfish Gene", "Richard Dawkins", "Science",
                "978-0198788607", 1976,
                "A gene-centred explanation of evolution and natural selection.",
                "RESERVED", 1, 0));
        books.add(new Book(nextBookId++, "Sapiens", "Yuval Noah Harari", "History",
                "978-0062316097", 2011,
                "Broad sweep of human history from the Stone Age to modern societies.",
                "AVAILABLE", 2, 2));
        books.add(new Book(nextBookId++, "Atomic Habits", "James Clear", "Self-Help",
                "978-0735211292", 2018,
                "Step-by-step framework for building good habits and breaking bad ones.",
                "AVAILABLE", 3, 3));
    }

    private void seedMembers() {
        // Plain-text passwords are used only for this in-memory coursework demo (no DB or hashing library).
        members.add(new Member(nextMemberId++, "Amaya Perera", "amaya@bookverse.edu",
                "amaya", "member123", "MEMBER", "071-555-0101", "2026-09-10"));
        members.add(new Member(nextMemberId++, "Kasun Silva", "kasun@bookverse.edu",
                "kasun", "member123", "MEMBER", "071-555-0102", "2026-10-04"));
        members.add(new Member(nextMemberId++, "Nimali Fernando", "librarian@bookverse.edu",
                "librarian", "admin123", "LIBRARIAN", "071-555-0199", "2025-01-15"));
    }

    private void seedReservations() {
        reservations.add(new Reservation(nextReservationId++, 1, "Amaya Perera", 4,
                "The Pragmatic Programmer", "RESERVED", "2026-12-28", "2027-01-04", ""));
        reservations.add(new Reservation(nextReservationId++, 1, "Amaya Perera", 2,
                "Effective Java", "BORROWED", "2026-12-18", "2027-01-01", ""));
        reservations.add(new Reservation(nextReservationId++, 1, "Amaya Perera", 5,
                "Dune", "RETURNED", "2026-11-10", "2026-11-24", "2026-11-22"));
        reservations.add(new Reservation(nextReservationId++, 2, "Kasun Silva", 8,
                "The Selfish Gene", "RESERVED", "2026-12-29", "2027-01-05", ""));
        reservations.add(new Reservation(nextReservationId++, 2, "Kasun Silva", 9,
                "Sapiens", "RETURNED", "2026-11-05", "2026-11-19", "2026-11-18"));
        reservations.add(new Reservation(nextReservationId++, 1, "Amaya Perera", 6,
                "1984", "CANCELLED", "2026-12-01", "", ""));
    }

    private void seedAnnouncements() {
        announcements.add(new Announcement(nextAnnouncementId++,
                "Extended Holiday Opening Hours",
                "The main reading room stays open until 8:00 PM through 2 January.",
                "Nimali Fernando", "2026-12-28", "IMPORTANT"));
        announcements.add(new Announcement(nextAnnouncementId++,
                "New Programming Books Available",
                "Fresh copies of Clean Code and Head First Servlets and JSP are now on the shelves.",
                "Nimali Fernando", "2026-12-20", "NORMAL"));
        announcements.add(new Announcement(nextAnnouncementId++,
                "Return Reminder for Active Loans",
                "Please check your borrowing records and return or renew items before the due date.",
                "Nimali Fernando", "2026-12-15", "IMPORTANT"));
    }

    public List<Book> getBooks() {
        return books;
    }

    public List<Member> getMembers() {
        return members;
    }

    public List<Reservation> getReservations() {
        return reservations;
    }

    public List<Announcement> getAnnouncements() {
        return announcements;
    }

    public int nextBookId() {
        return nextBookId++;
    }

    public int nextMemberId() {
        return nextMemberId++;
    }

    public int nextReservationId() {
        return nextReservationId++;
    }

    public int nextAnnouncementId() {
        return nextAnnouncementId++;
    }
}
