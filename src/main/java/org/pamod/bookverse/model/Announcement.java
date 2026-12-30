package org.pamod.bookverse.model;

import java.io.Serializable;

/**
 * JavaBean representing a library announcement posted by a librarian.
 */
public class Announcement implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private String title;
    private String message;
    private String postedBy;
    // Stored as ISO date text (yyyy-MM-dd) to keep JSP/EL display simple
    private String postedDate;
    // Expected values: NORMAL, IMPORTANT
    private String priority;

    // Required public no-arg constructor for JavaBean compliance and jsp:useBean
    public Announcement() {
    }

    // Convenience constructor for creating sample records in DataStore
    public Announcement(int id, String title, String message, String postedBy,
                        String postedDate, String priority) {
        this.id = id;
        this.title = title;
        this.message = message;
        this.postedBy = postedBy;
        this.postedDate = postedDate;
        this.priority = priority;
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

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public String getPostedBy() {
        return postedBy;
    }

    public void setPostedBy(String postedBy) {
        this.postedBy = postedBy;
    }

    public String getPostedDate() {
        return postedDate;
    }

    public void setPostedDate(String postedDate) {
        this.postedDate = postedDate;
    }

    public String getPriority() {
        return priority;
    }

    public void setPriority(String priority) {
        this.priority = priority;
    }
}
