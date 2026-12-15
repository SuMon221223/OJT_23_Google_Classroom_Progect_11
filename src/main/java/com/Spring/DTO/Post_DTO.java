package com.Spring.DTO;

import java.time.LocalDateTime;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class Post_DTO {
    private Integer id;
    private Integer classId;
    private Integer userId;
    private String authorName;
    private String message;
    private LocalDateTime createdAt;
}