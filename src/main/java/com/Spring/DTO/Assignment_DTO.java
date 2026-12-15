package com.Spring.DTO;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;
import lombok.Getter;
import lombok.Setter;

@Getter @Setter
public class Assignment_DTO {
    private Integer id;
    private Integer classId;
    private String title;
    private String description;
    private Integer totalMarks;
    private String dueDateStr;
    private LocalDateTime dueDate;

    // "ALL", "ONLY", or "SKIP"
    private String assignMode = "ALL";
    private boolean assignedToAll = true;
    private List<Integer> assignedStudentIds = new ArrayList<>();
    private List<String> assignedStudentNames = new ArrayList<>();

    public String getAssignedStudentNamesText() {
        if (assignedStudentNames == null || assignedStudentNames.isEmpty()) {
            return "";
        }
        return String.join(", ", assignedStudentNames);
    }

    public String getAssignedStudentIdsCsv() {
        if (assignedStudentIds == null || assignedStudentIds.isEmpty()) {
            return "";
        }
        return assignedStudentIds.stream()
                .map(String::valueOf)
                .collect(Collectors.joining(","));
    }

    public String getDueDateForInput() {
        if (dueDate == null) {
            return "";
        }
        return dueDate.format(DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm"));
    }

    public boolean isPastDue() {
        return dueDate != null && LocalDateTime.now().isAfter(dueDate);
    }
}