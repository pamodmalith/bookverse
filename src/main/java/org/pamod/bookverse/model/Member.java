package org.pamod.bookverse.model;

import java.io.Serializable;

/**
 * JavaBean representing a portal user (MEMBER or LIBRARIAN).
 * Fields use simple String/int types so jsp:setProperty property="*" binds directly.
 */
public class Member implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private String fullName;
    private String email;
    private String username;
    private String password;
    // Expected values: MEMBER, LIBRARIAN
    private String role;
    private String phone;
    // Stored as ISO date text (yyyy-MM-dd) to keep JSP/EL display simple
    private String joinedDate;

    // Required public no-arg constructor for JavaBean compliance and jsp:useBean
    public Member() {
    }

    // Convenience constructor for creating sample records in DataStore
    public Member(int id, String fullName, String email, String username,
                  String password, String role, String phone, String joinedDate) {
        this.id = id;
        this.fullName = fullName;
        this.email = email;
        this.username = username;
        this.password = password;
        this.role = role;
        this.phone = phone;
        this.joinedDate = joinedDate;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getJoinedDate() {
        return joinedDate;
    }

    public void setJoinedDate(String joinedDate) {
        this.joinedDate = joinedDate;
    }
}
