package com.Spring.Entity;

import javax.persistence.*;

import lombok.Getter;
import lombok.Setter;

import java.time.LocalDateTime;

@Entity
@Table(name = "classrooms")
@Getter @Setter
public class Classroom_Entity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "class_name", nullable = false)
    private String className;

    @Column(name = "subject")
    private String subject;

    @Column(name = "class_code", unique = true, nullable = false)
    private String classCode;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "teacher_id")
    private User_Entity teacher;

    @Column(name = "archived", nullable = false)
    private boolean archived = false;

    @Column(name = "created_at")
    private LocalDateTime createdAt = LocalDateTime.now();

    
}