package org.pamod.bookverse.model;

import java.io.Serializable;

/**
 * JavaBean representing a single book in the BookVerse catalogue.
 * Implements Serializable so instances can safely live in session or application scope.
 */
public class Book implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private String title;
    private String author;
    private String category;
    private String isbn;
    private int publicationYear;
    private String description;
    // Expected values: AVAILABLE, RESERVED, BORROWED
    private String status;
    private int totalCopies;
    private int availableCopies;

    // Required public no-arg constructor for JavaBean compliance and jsp:useBean
    public Book() {
    }

    // Convenience constructor for creating sample records in DataStore
    public Book(int id, String title, String author, String category, String isbn,
                int publicationYear, String description, String status,
                int totalCopies, int availableCopies) {
        this.id = id;
        this.title = title;
        this.author = author;
        this.category = category;
        this.isbn = isbn;
        this.publicationYear = publicationYear;
        this.description = description;
        this.status = status;
        this.totalCopies = totalCopies;
        this.availableCopies = availableCopies;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getIsbn() {
        return isbn;
    }

    public void setIsbn(String isbn) {
        this.isbn = isbn;
    }

    public int getPublicationYear() {
        return publicationYear;
    }

    public void setPublicationYear(int publicationYear) {
        this.publicationYear = publicationYear;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public int getTotalCopies() {
        return totalCopies;
    }

    public void setTotalCopies(int totalCopies) {
        this.totalCopies = totalCopies;
    }

    public int getAvailableCopies() {
        return availableCopies;
    }

    public void setAvailableCopies(int availableCopies) {
        this.availableCopies = availableCopies;
    }
}
