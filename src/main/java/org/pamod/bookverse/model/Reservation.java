package org.pamod.bookverse.model;

import java.io.Serializable;

/**
 * JavaBean representing a member's reservation, active loan, or past reading record.
 * Book title and member name are included for simple EL display in JSP tables.
 */
public class Reservation implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private int memberId;
    private String memberName;
    private int bookId;
    private String bookTitle;
    // Expected values: RESERVED, BORROWED, RETURNED, CANCELLED
    private String status;
    // Stored as ISO date text (yyyy-MM-dd) to avoid extra date-formatting libraries
    private String reservedDate;
    private String dueDate;
    private String returnedDate;

    // Required public no-arg constructor for JavaBean compliance and jsp:useBean
    public Reservation() {
    }

    // Convenience constructor for creating sample records in DataStore
    public Reservation(int id, int memberId, String memberName, int bookId,
                       String bookTitle, String status, String reservedDate,
                       String dueDate, String returnedDate) {
        this.id = id;
        this.memberId = memberId;
        this.memberName = memberName;
        this.bookId = bookId;
        this.bookTitle = bookTitle;
        this.status = status;
        this.reservedDate = reservedDate;
        this.dueDate = dueDate;
        this.returnedDate = returnedDate;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getMemberId() {
        return memberId;
    }

    public void setMemberId(int memberId) {
        this.memberId = memberId;
    }

    public String getMemberName() {
        return memberName;
    }

    public void setMemberName(String memberName) {
        this.memberName = memberName;
    }

    public int getBookId() {
        return bookId;
    }

    public void setBookId(int bookId) {
        this.bookId = bookId;
    }

    public String getBookTitle() {
        return bookTitle;
    }

    public void setBookTitle(String bookTitle) {
        this.bookTitle = bookTitle;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getReservedDate() {
        return reservedDate;
    }

    public void setReservedDate(String reservedDate) {
        this.reservedDate = reservedDate;
    }

    public String getDueDate() {
        return dueDate;
    }

    public void setDueDate(String dueDate) {
        this.dueDate = dueDate;
    }

    public String getReturnedDate() {
        return returnedDate;
    }

    public void setReturnedDate(String returnedDate) {
        this.returnedDate = returnedDate;
    }
}
