package com.Spring.DTO;

public class UserInviteNotice_DTO {

    private final Integer classId;
    private final String className;
    private final String subject;
    private final String inviterName;
    private final Integer targetUserId;
    private final String targetEmail;
    private final String role;

    public UserInviteNotice_DTO(Integer classId, String className, String subject, String inviterName,
                                Integer targetUserId, String targetEmail, String role) {
        this.classId = classId;
        this.className = className;
        this.subject = subject;
        this.inviterName = inviterName;
        this.targetUserId = targetUserId;
        this.targetEmail = targetEmail;
        this.role = role;
    }

    public Integer getClassId() {
        return classId;
    }

    public String getClassName() {
        return className;
    }

    public String getSubject() {
        return subject;
    }

    public String getInviterName() {
        return inviterName;
    }

    public Integer getTargetUserId() {
        return targetUserId;
    }

    public String getTargetEmail() {
        return targetEmail;
    }

    public String getRole() {
        return role;
    }
}