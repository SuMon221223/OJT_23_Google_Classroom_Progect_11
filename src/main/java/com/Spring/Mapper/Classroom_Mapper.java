package com.Spring.Mapper;

import com.Spring.DTO.Assignment_DTO;
import com.Spring.DTO.Class_Room_DTO;
import com.Spring.DTO.Post_DTO;
import com.Spring.DTO.Submission_Attachment_DTO;
import com.Spring.DTO.Submission_DTO;
import com.Spring.Entity.Assignment_Entity;
import com.Spring.Entity.Classroom_Entity;
import com.Spring.Entity.Post_Entity;
import com.Spring.Entity.Submission_Attachment_Entity;
import com.Spring.Entity.Submission_Entity;
import com.Spring.Entity.User_Entity;
import java.util.ArrayList;
import java.util.List;
import org.springframework.stereotype.Component;

@Component
public class Classroom_Mapper {

    public Class_Room_DTO toClassDTO(Classroom_Entity entity) {
        if (entity == null) {
            return null;
        }
        Class_Room_DTO dto = new Class_Room_DTO();
        dto.setId(entity.getId());
        dto.setClassName(entity.getClassName());
        dto.setSubject(entity.getSubject());
        dto.setClassCode(entity.getClassCode());
        dto.setArchived(entity.isArchived());
        if (entity.getTeacher() != null) {
            dto.setTeacherId(entity.getTeacher().getId());
            dto.setTeacherName(entity.getTeacher().getFullName());
        }
        return dto;
    }

    public Classroom_Entity toClassEntity(Class_Room_DTO dto, User_Entity teacher) {
        if (dto == null) {
            return null;
        }
        Classroom_Entity entity = new Classroom_Entity();
        entity.setId(dto.getId());
        entity.setClassName(dto.getClassName());
        entity.setSubject(dto.getSubject());
        entity.setClassCode(dto.getClassCode());
        entity.setTeacher(teacher);
        entity.setArchived(dto.isArchived());
        return entity;
    }

    public Post_DTO toPostDTO(Post_Entity entity) {
        if (entity == null) {
            return null;
        }
        Post_DTO dto = new Post_DTO();
        dto.setId(entity.getId());
        dto.setMessage(entity.getMessage());
        if (entity.getClassroom() != null) {
            dto.setClassId(entity.getClassroom().getId());
        }
        if (entity.getAuthor() != null) {
            dto.setUserId(entity.getAuthor().getId());
            dto.setAuthorName(entity.getAuthor().getFullName());
        }
        dto.setCreatedAt(entity.getCreatedAt());
        return dto;
    }

    public Assignment_DTO toAssignmentDTO(Assignment_Entity entity) {
        if (entity == null) {
            return null;
        }
        Assignment_DTO dto = new Assignment_DTO();
        dto.setId(entity.getId());
        dto.setTitle(entity.getTitle());
        dto.setDescription(entity.getDescription());
        dto.setTotalMarks(entity.getTotalMarks());
        dto.setDueDate(entity.getDueDate());
        if (entity.getClassroom() != null) {
            dto.setClassId(entity.getClassroom().getId());
        }

        if (entity.getAssignedStudents() == null || entity.getAssignedStudents().isEmpty()) {
            dto.setAssignedToAll(true);
        } else {
            dto.setAssignedToAll(false);
            List<Integer> ids = new ArrayList<>();
            List<String> names = new ArrayList<>();
            for (User_Entity u : entity.getAssignedStudents()) {
                if (u != null && u.getId() != null) {
                    ids.add(u.getId());
                    names.add(u.getFullName());
                }
            }
            dto.setAssignedStudentIds(ids);
            dto.setAssignedStudentNames(names);
        }
        return dto;
    }

    public Assignment_Entity toAssignmentEntity(Assignment_DTO dto, Classroom_Entity classroom) {
        if (dto == null) {
            return null;
        }
        Assignment_Entity entity = new Assignment_Entity();
        entity.setId(dto.getId());
        entity.setTitle(dto.getTitle());
        entity.setDescription(dto.getDescription());
        entity.setTotalMarks(dto.getTotalMarks());
        entity.setDueDate(dto.getDueDate());
        entity.setClassroom(classroom);
        return entity;
    }

    public Submission_DTO toSubmissionDTO(Submission_Entity entity) {
        if (entity == null) {
            return null;
        }
        Submission_DTO dto = new Submission_DTO();
        dto.setId(entity.getId());
        dto.setAnswerText(entity.getAnswerText());
        dto.setAttachmentName(entity.getAttachmentName());
        dto.setAttachmentPath(entity.getAttachmentPath());
        dto.setMarksGiven(entity.getMarksGiven());
        dto.setStatus(entity.getStatus());
        dto.setSubmittedAt(entity.getSubmittedAt());

        boolean isLate = "LATE".equalsIgnoreCase(entity.getStatus());
        if (!isLate && entity.getSubmittedAt() != null
                && entity.getAssignment() != null
                && entity.getAssignment().getDueDate() != null
                && entity.getSubmittedAt().isAfter(entity.getAssignment().getDueDate())) {
            isLate = true;
        }
        dto.setLate(isLate);

        List<Submission_Attachment_DTO> attDtos = new ArrayList<>();
        if (entity.getAttachments() != null) {
            for (Submission_Attachment_Entity att : entity.getAttachments()) {
                if (att != null) {
                    Submission_Attachment_DTO aDto = new Submission_Attachment_DTO();
                    aDto.setId(att.getId());
                    aDto.setFileName(att.getFileName());
                    aDto.setStoredPath(att.getStoredPath());
                    attDtos.add(aDto);
                }
            }
        }
        dto.setAttachments(attDtos);

        if (entity.getAssignment() != null) {
            dto.setAssignmentId(entity.getAssignment().getId());
            dto.setAssignmentTitle(entity.getAssignment().getTitle());
            dto.setTotalMarks(entity.getAssignment().getTotalMarks());
            if (entity.getAssignment().getClassroom() != null) {
                dto.setClassId(entity.getAssignment().getClassroom().getId());
            }
        }
        if (entity.getStudent() != null) {
            dto.setStudentId(entity.getStudent().getId());
            dto.setStudentName(entity.getStudent().getFullName());
        }
        return dto;
    }
}