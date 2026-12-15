package com.Spring.DTO;

public class PendingInvite_DTO {

    private final Integer userId;
    private final String fullName;
    private final String email;
    private final String role;

    public PendingInvite_DTO(Integer userId, String fullName, String email, String role) {
        this.userId = userId;
        this.fullName = fullName;
        this.email = email;
        this.role = role;
    }

    public Integer getUserId() {
        return userId;
    }

    public String getFullName() {
        return fullName;
    }

    public String getEmail() {
        return email;
    }

    public String getRole() {
        return role;
    }
}