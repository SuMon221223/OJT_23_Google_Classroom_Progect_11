package com.Spring.Service;

import com.Spring.DTO.Class_Room_DTO;
import com.Spring.DTO.PendingInvite_DTO;
import com.Spring.DTO.Post_DTO;
import com.Spring.DTO.UserInviteNotice_DTO;
import com.Spring.Entity.Class_Student_Entity;
import com.Spring.Entity.Classroom_Entity;
import com.Spring.Entity.Post_Entity;
import com.Spring.Entity.User_Entity;
import com.Spring.Mapper.Classroom_Mapper;
import com.Spring.Repository.Class_Room_Repository;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.concurrent.ConcurrentHashMap;
import java.util.stream.Collectors;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class Class_Room_Service {

    private static final String CLASS_CODE_CHARS = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    private static final SecureRandom SECURE_RANDOM = new SecureRandom();
    private static final int CLASS_CODE_LENGTH = 6;

    private final Class_Room_Repository repository;
    private final Classroom_Mapper mapper;

    private final Map<Integer, List<PendingInvite_DTO>> pendingInvitesByClass = new ConcurrentHashMap<>();

    public Class_Room_Service(Class_Room_Repository repository, Classroom_Mapper mapper) {
        this.repository = repository;
        this.mapper = mapper;
    }

    private String generateUniqueClassCode() {
        String code;
        do {
            StringBuilder sb = new StringBuilder(CLASS_CODE_LENGTH);
            for (int i = 0; i < CLASS_CODE_LENGTH; i++) {
                int idx = SECURE_RANDOM.nextInt(CLASS_CODE_CHARS.length());
                sb.append(CLASS_CODE_CHARS.charAt(idx));
            }
            code = sb.toString();
        } while (repository.findClassByCode(code) != null);
        return code;
    }

    @Transactional(readOnly = true)
    public List<User_Entity> getAllUsers() {
        List<User_Entity> users = repository.findAllUsers();
        return (users != null) ? users : Collections.emptyList();
    }

    @Transactional(readOnly = true)
    public User_Entity findUserById(Integer id) {
        return (id != null) ? repository.findUserById(id) : null;
    }

    @Transactional(readOnly = true)
    public List<Class_Room_DTO> getTeachingClasses(Integer userId) {
        if (userId == null) {
            return Collections.emptyList();
        }
        List<Classroom_Entity> list = repository.findClassesByTeacher(userId);
        if (list == null) {
            return Collections.emptyList();
        }
        return list.stream()
                .filter(c -> c != null && !c.isArchived())
                .map(mapper::toClassDTO)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public List<Class_Room_DTO> getEnrolledClasses(Integer userId) {
        if (userId == null) {
            return Collections.emptyList();
        }
        List<Classroom_Entity> list = repository.findClassesByStudent(userId);
        if (list == null) {
            return Collections.emptyList();
        }
        return list.stream()
                .filter(c -> c != null && !c.isArchived())
                .map(mapper::toClassDTO)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public List<Class_Room_DTO> getArchivedClasses(Integer userId) {
        if (userId == null) {
            return Collections.emptyList();
        }
        List<Classroom_Entity> list = repository.findArchivedClassesByUser(userId);
        if (list == null) {
            return Collections.emptyList();
        }
        return list.stream()
                .filter(Objects::nonNull)
                .map(mapper::toClassDTO)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public List<Class_Room_DTO> getClassesForUser(User_Entity user) {
        if (user == null || user.getId() == null) {
            return Collections.emptyList();
        }
        Map<Integer, Class_Room_DTO> merged = new LinkedHashMap<>();
        for (Class_Room_DTO c : getTeachingClasses(user.getId())) {
            if (c != null && c.getId() != null) {
                merged.put(c.getId(), c);
            }
        }
        for (Class_Room_DTO c : getEnrolledClasses(user.getId())) {
            if (c != null && c.getId() != null) {
                merged.putIfAbsent(c.getId(), c);
            }
        }
        return new ArrayList<>(merged.values());
    }

    public void createClass(Class_Room_DTO dto, Integer userId) {
        if (dto == null || userId == null) {
            return;
        }
        User_Entity creator = repository.findUserById(userId);
        dto.setClassCode(generateUniqueClassCode());
        dto.setArchived(false);
        Classroom_Entity classroom = mapper.toClassEntity(dto, creator);
        repository.saveClass(classroom);
    }

    public void updateClass(Integer classId, Class_Room_DTO dto) {
        if (classId == null || dto == null) {
            return;
        }
        Classroom_Entity classroom = repository.findClassById(classId);
        if (classroom != null) {
            if (dto.getClassName() != null && !dto.getClassName().isBlank()) {
                classroom.setClassName(dto.getClassName().trim());
            }
            if (dto.getSubject() != null) {
                classroom.setSubject(dto.getSubject().trim());
            }
            repository.saveClass(classroom);
        }
    }

    public void copyClass(Integer classId, Integer userId) {
        if (classId == null || userId == null) {
            return;
        }
        Classroom_Entity original = repository.findClassById(classId);
        User_Entity creator = repository.findUserById(userId);
        if (original != null && creator != null) {
            Class_Room_DTO copyDto = new Class_Room_DTO();
            copyDto.setClassName("Copy of " + original.getClassName());
            copyDto.setSubject(original.getSubject());
            copyDto.setClassCode(generateUniqueClassCode());
            copyDto.setArchived(false);
            Classroom_Entity copied = mapper.toClassEntity(copyDto, creator);
            repository.saveClass(copied);
        }
    }

    public void archiveClass(Integer classId) {
        if (classId == null) {
            return;
        }
        Classroom_Entity classroom = repository.findClassById(classId);
        if (classroom != null) {
            classroom.setArchived(true);
            repository.saveClass(classroom);
        }
    }

    public void restoreClass(Integer classId) {
        if (classId == null) {
            return;
        }
        Classroom_Entity classroom = repository.findClassById(classId);
        if (classroom != null) {
            classroom.setArchived(false);
            repository.saveClass(classroom);
        }
    }

    public void unenrollStudent(Integer classId, Integer userId) {
        if (classId == null || userId == null) {
            return;
        }
        repository.removeStudentEnrollment(classId, userId);
        removePendingInvite(classId, userId, "student");
    }

    public void removeCoTeacher(Integer classId, Integer teacherUserId) {
        if (classId == null || teacherUserId == null) {
            return;
        }
        Classroom_Entity c = repository.findClassById(classId);
        if (c != null && c.getTeacher() != null && teacherUserId.equals(c.getTeacher().getId())) {
            return; // မူလ Owner teacher ကို ဖြုတ်လို့မရအောင် ကာထားမယ်
        }
        repository.removeStudentEnrollment(classId, teacherUserId);
        removePendingInvite(classId, teacherUserId, "teacher");
    }

    public String joinClassByCode(String classCode, Integer userId) {
        if (classCode == null || classCode.isBlank()) {
            return "Class Code is wrong";
        }
        Classroom_Entity classroom = repository.findClassByCode(classCode.trim().toUpperCase());
        if (classroom == null) {
            return "Class Code is incorrect";
        }
        if (isTeacherInClass(classroom.getId(), userId)) {
            return "You are already a teacher in this class";
        }
        if (repository.isStudentEnrolled(classroom.getId(), userId)) {
            return "You already enter with student";
        }
        User_Entity student = repository.findUserById(userId);
        Class_Student_Entity enrollment = new Class_Student_Entity();
        enrollment.setClassroom(classroom);
        enrollment.setStudent(student);
        enrollment.setRole("STUDENT");
        repository.enrollStudent(enrollment);
        removePendingInvite(classroom.getId(), userId, "student");
        return null;
    }

    public String inviteUserToClass(Integer classId, Integer targetUserId, String role) {
        if (classId == null || targetUserId == null) {
            return "Invalid class or user";
        }
        Classroom_Entity classroom = repository.findClassById(classId);
        User_Entity targetUser = repository.findUserById(targetUserId);
        if (classroom == null || targetUser == null) {
            return "Class or user not found";
        }

        String normalizedRole = ("teacher".equalsIgnoreCase(role)) ? "teacher" : "student";
        if ("teacher".equals(normalizedRole)) {
            if (isTeacherInClass(classId, targetUserId)) {
                return "User is already a teacher of this class";
            }
            addPendingInvite(classId, targetUser, "teacher");
            return null;
        }

        if (isTeacherInClass(classId, targetUserId)) {
            return "User is already a teacher of this class";
        }
        if (!repository.isStudentEnrolled(classId, targetUserId)) {
            Class_Student_Entity enrollment = new Class_Student_Entity();
            enrollment.setClassroom(classroom);
            enrollment.setStudent(targetUser);
            enrollment.setRole("STUDENT");
            repository.enrollStudent(enrollment);
        }
        removePendingInvite(classId, targetUserId, "student");
        return null;
    }

    public String acceptInvite(Integer classId, Integer targetUserId, String role) {
        if (classId == null || targetUserId == null) {
            return "Invalid class or user";
        }
        Classroom_Entity classroom = repository.findClassById(classId);
        User_Entity targetUser = repository.findUserById(targetUserId);
        if (classroom == null || targetUser == null) {
            return "Class or user not found";
        }

        String normalizedRole = ("teacher".equalsIgnoreCase(role)) ? "teacher" : "student";
        if ("teacher".equals(normalizedRole)) {
            // မူလ Teacher ကို Replace မလုပ်ဘဲ Co-teacher အဖြစ် ထပ်ပေါင်းထည့်မယ်
            boolean isMainTeacher = classroom.getTeacher() != null
                    && targetUserId.equals(classroom.getTeacher().getId());
            if (!isMainTeacher) {
                Class_Student_Entity existing = repository.findEnrollment(classId, targetUserId);
                if (existing != null) {
                    existing.setRole("TEACHER");
                    repository.enrollStudent(existing);
                } else {
                    Class_Student_Entity coTeacher = new Class_Student_Entity();
                    coTeacher.setClassroom(classroom);
                    coTeacher.setStudent(targetUser);
                    coTeacher.setRole("TEACHER");
                    repository.enrollStudent(coTeacher);
                }
            }
            removePendingInvite(classId, targetUserId, "teacher");
            return null;
        }

        if (!isTeacherInClass(classId, targetUserId) && !repository.isStudentEnrolled(classId, targetUserId)) {
            Class_Student_Entity enrollment = new Class_Student_Entity();
            enrollment.setClassroom(classroom);
            enrollment.setStudent(targetUser);
            enrollment.setRole("STUDENT");
            repository.enrollStudent(enrollment);
        }
        removePendingInvite(classId, targetUserId, "student");
        return null;
    }

    private void addPendingInvite(Integer classId, User_Entity user, String role) {
        if (classId == null || user == null) {
            return;
        }
        List<PendingInvite_DTO> list = pendingInvitesByClass.computeIfAbsent(classId, k -> new ArrayList<>());
        boolean alreadyInvited = list.stream()
                .anyMatch(p -> Objects.equals(p.getUserId(), user.getId()) && role.equals(p.getRole()));
        if (!alreadyInvited) {
            list.add(new PendingInvite_DTO(user.getId(), user.getFullName(), user.getEmail(), role));
        }
    }

    private void removePendingInvite(Integer classId, Integer userId, String role) {
        if (classId == null || userId == null) {
            return;
        }
        List<PendingInvite_DTO> list = pendingInvitesByClass.get(classId);
        if (list != null) {
            list.removeIf(p -> Objects.equals(p.getUserId(), userId) && role.equals(p.getRole()));
        }
    }

    public void removePendingInviteByUser(Integer classId, Integer targetUserId, String role) {
        removePendingInvite(classId, targetUserId, role);
    }

    @Transactional(readOnly = true)
    public List<PendingInvite_DTO> getInvitedTeachers(Integer classId) {
        if (classId == null) {
            return Collections.emptyList();
        }
        List<PendingInvite_DTO> list = pendingInvitesByClass.get(classId);
        if (list == null) {
            return Collections.emptyList();
        }
        return list.stream()
                .filter(p -> "teacher".equalsIgnoreCase(p.getRole()))
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public List<PendingInvite_DTO> getInvitedStudents(Integer classId) {
        if (classId == null) {
            return Collections.emptyList();
        }
        List<PendingInvite_DTO> list = pendingInvitesByClass.get(classId);
        if (list == null) {
            return Collections.emptyList();
        }
        return list.stream()
                .filter(p -> "student".equalsIgnoreCase(p.getRole()))
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public List<UserInviteNotice_DTO> getPendingInvitesForUser(Integer userId, String email) {
        if (userId == null && (email == null || email.isBlank())) {
            return Collections.emptyList();
        }
        List<UserInviteNotice_DTO> notices = new ArrayList<>();
        for (Map.Entry<Integer, List<PendingInvite_DTO>> entry : pendingInvitesByClass.entrySet()) {
            Integer classId = entry.getKey();
            Classroom_Entity c = repository.findClassById(classId);
            if (c == null) {
                continue;
            }
            String inviterName = (c.getTeacher() != null && c.getTeacher().getFullName() != null)
                    ? c.getTeacher().getFullName()
                    : "Teacher";
            for (PendingInvite_DTO p : entry.getValue()) {
                boolean matchId = (userId != null && Objects.equals(userId, p.getUserId()));
                boolean matchEmail = (email != null && !email.isBlank()
                        && p.getEmail() != null && email.equalsIgnoreCase(p.getEmail()));
                if (matchId || matchEmail) {
                    notices.add(new UserInviteNotice_DTO(
                            classId,
                            c.getClassName(),
                            c.getSubject(),
                            inviterName,
                            userId != null ? userId : p.getUserId(),
                            p.getEmail(),
                            p.getRole()
                    ));
                }
            }
        }
        return notices;
    }

    @Transactional(readOnly = true)
    public boolean isTeacherInClass(Integer classId, Integer userId) {
        if (classId == null || userId == null) {
            return false;
        }
        Classroom_Entity c = repository.findClassById(classId);
        if (c != null && c.getTeacher() != null && userId.equals(c.getTeacher().getId())) {
            return true;
        }
        return repository.isCoTeacher(classId, userId);
    }

    @Transactional(readOnly = true)
    public boolean isStudentInClass(Integer classId, Integer userId) {
        if (classId == null || userId == null) {
            return false;
        }
        return repository.isStudentEnrolled(classId, userId);
    }

    @Transactional(readOnly = true)
    public Class_Room_DTO getClassDetail(Integer classId) {
        if (classId == null) {
            return null;
        }
        Classroom_Entity c = repository.findClassById(classId);
        return c != null ? mapper.toClassDTO(c) : null;
    }

    @Transactional(readOnly = true)
    public List<Class_Student_Entity> getClassStudents(Integer classId) {
        if (classId == null) {
            return Collections.emptyList();
        }
        List<Class_Student_Entity> list = repository.findStudentsInClass(classId);
        return (list != null) ? list : Collections.emptyList();
    }

    @Transactional(readOnly = true)
    public List<Class_Student_Entity> getCoTeachers(Integer classId) {
        if (classId == null) {
            return Collections.emptyList();
        }
        List<Class_Student_Entity> list = repository.findCoTeachersInClass(classId);
        return (list != null) ? list : Collections.emptyList();
    }

    public void addPost(Post_DTO dto) {
        if (dto == null) {
            return;
        }
        Classroom_Entity classroom = repository.findClassById(dto.getClassId());
        User_Entity author = repository.findUserById(dto.getUserId());
        Post_Entity post = new Post_Entity();
        post.setClassroom(classroom);
        post.setAuthor(author);
        post.setMessage(dto.getMessage());
        repository.savePost(post);
    }

    public void deletePost(Integer postId) {
        if (postId != null) {
            repository.deletePost(postId);
        }
    }

    @Transactional(readOnly = true)
    public List<Post_DTO> getPosts(Integer classId) {
        if (classId == null) {
            return Collections.emptyList();
        }
        List<Post_Entity> list = repository.findPostsByClassId(classId);
        if (list == null) {
            return Collections.emptyList();
        }
        return list.stream().map(mapper::toPostDTO).collect(Collectors.toList());
    }
}