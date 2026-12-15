package com.Spring.DTO;

import lombok.Getter;
import lombok.Setter;

@Getter @Setter
public class Submission_Attachment_DTO {
    private Integer id;
    private String fileName;
    private String storedPath;

    public boolean isImage() {
        String target = (fileName != null && !fileName.isBlank()) ? fileName : storedPath;
        if (target == null) {
            return false;
        }
        String lower = target.toLowerCase();
        return lower.endsWith(".png")
                || lower.endsWith(".jpg")
                || lower.endsWith(".jpeg")
                || lower.endsWith(".gif")
                || lower.endsWith(".webp");
    }
}