package com.Spring.DTO;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class Submission_DTO {
    private Integer id;
    private Integer classId;
    private Integer assignmentId;
    private String assignmentTitle;
    private Integer studentId;
    private String studentName;
    private String answerText;
    private String attachmentName;
    private String attachmentPath;
    private List<Submission_Attachment_DTO> attachments = new ArrayList<>();
    private Integer marksGiven;
    private Integer totalMarks;
    private String status;
    private boolean late;
    private LocalDateTime submittedAt;

    public String getFormattedSubmittedAt() {
        if (submittedAt == null) {
            return "";
        }
        return submittedAt.format(DateTimeFormatter.ofPattern("MMM d, HH:mm", Locale.ENGLISH));
    }
}