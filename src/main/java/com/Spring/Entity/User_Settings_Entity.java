package com.Spring.Entity;

import javax.persistence.*;

import lombok.Getter;
import lombok.Setter;

@Entity
@Table(name = "user_settings")
@Getter
@Setter
public class User_Settings_Entity {

    @Id
    @Column(name = "user_id")
    private Integer userId;

    @Column(name = "default_home_mode", length = 20)
    private String defaultHomeMode = "enrolled"; // enrolled | teaching

    @Column(name = "notify_announcements")
    private boolean notifyAnnouncements = true;

    @Column(name = "notify_assignments")
    private boolean notifyAssignments = true;

    @Column(name = "notify_grades")
    private boolean notifyGrades = true;

    @Column(name = "notify_comments")
    private boolean notifyComments = true;

    // Mute လုပ်ထားတဲ့ classId တွေကို comma ခံပြီးသိမ်းမယ် (ဥပမာ "3,7,12")
    @Column(name = "muted_class_ids", length = 500)
    private String mutedClassIds = "";

}