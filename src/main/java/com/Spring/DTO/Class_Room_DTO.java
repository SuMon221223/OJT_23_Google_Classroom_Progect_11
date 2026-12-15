package com.Spring.DTO;

import lombok.Getter;
import lombok.Setter;

@Getter @Setter
public class Class_Room_DTO {

    private Integer id;
    private String className;
    private String subject;
    private String classCode;
    private Integer teacherId;
    private String teacherName;
    private boolean archived;
}