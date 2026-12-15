package com.Spring.Repository;

import com.Spring.Entity.*;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Repository
@Transactional
public class Class_Room_Repository {

    private final SessionFactory sessionFactory;

    public Class_Room_Repository(SessionFactory sessionFactory) {
        this.sessionFactory = sessionFactory;
    }

    private Session currentSession() {
        return sessionFactory.getCurrentSession();
    }

    private void flushMerge(Object entity) {
        if (entity == null) {
            return;
        }
        Session s = currentSession();
        s.merge(entity);
        s.flush();
    }

    public void flushDeleteById(Class<?> entityClass, Integer id) {
        if (id == null) {
            return;
        }
        Session s = currentSession();
        Object entity = s.get(entityClass, id);
        if (entity != null) {
            s.remove(entity);
            s.flush();
        }
    }

    public List<User_Entity> findAllUsers() {
        return currentSession()
                .createQuery("from User_Entity order by fullName asc", User_Entity.class)
                .getResultList();
    }

    public User_Entity findUserById(Integer id) {
        return id == null ? null : currentSession().get(User_Entity.class, id);
    }

    public Classroom_Entity findClassById(Integer id) {
        return id == null ? null : currentSession().get(Classroom_Entity.class, id);
    }

    public Classroom_Entity findClassByCode(String code) {
        if (code == null || code.isBlank()) {
            return null;
        }
        List<Classroom_Entity> list = currentSession()
                .createQuery("from Classroom_Entity where upper(classCode) = :code", Classroom_Entity.class)
                .setParameter("code", code.trim().toUpperCase())
                .setMaxResults(1)
                .getResultList();
        return list.isEmpty() ? null : list.get(0);
    }

    public void saveClass(Classroom_Entity classroom) {
        if (classroom != null) {
            currentSession().merge(classroom);
        }
    }

    public List<Classroom_Entity> findClassesByTeacher(Integer teacherId) {
        if (teacherId == null) {
            return Collections.emptyList();
        }
        Map<Integer, Classroom_Entity> merged = new LinkedHashMap<>();

        // 1. ကိုယ်တိုင် Create ထားတဲ့ Class တွေ
        List<Classroom_Entity> owned = currentSession()
                .createQuery("from Classroom_Entity where teacher.id = :tid and archived = false order by id desc",
                        Classroom_Entity.class)
                .setParameter("tid", teacherId)
                .getResultList();
        for (Classroom_Entity c : owned) {
            if (c != null && c.getId() != null) {
                merged.put(c.getId(), c);
            }
        }

        // 2. Co-teacher အဖြစ် Invite Accept ထားတဲ့ Class တွေ
        List<Classroom_Entity> coTaught = currentSession()
                .createQuery("select cs.classroom from Class_Student_Entity cs " +
                             "where cs.student.id = :tid and upper(cs.role) = 'TEACHER' " +
                             "and cs.classroom.archived = false order by cs.classroom.id desc",
                        Classroom_Entity.class)
                .setParameter("tid", teacherId)
                .getResultList();
        for (Classroom_Entity c : coTaught) {
            if (c != null && c.getId() != null) {
                merged.putIfAbsent(c.getId(), c);
            }
        }

        return new ArrayList<>(merged.values());
    }

    public List<Classroom_Entity> findClassesByStudent(Integer studentId) {
        if (studentId == null) {
            return Collections.emptyList();
        }
        return currentSession()
                .createQuery("select cs.classroom from Class_Student_Entity cs " +
                             "where cs.student.id = :sid and (cs.role is null or upper(cs.role) = 'STUDENT') " +
                             "and cs.classroom.archived = false order by cs.classroom.id desc",
                        Classroom_Entity.class)
                .setParameter("sid", studentId)
                .getResultList();
    }

    public List<Classroom_Entity> findArchivedClassesByUser(Integer userId) {
        if (userId == null) {
            return Collections.emptyList();
        }
        Map<Integer, Classroom_Entity> merged = new LinkedHashMap<>();

        List<Classroom_Entity> taughtArchived = currentSession()
                .createQuery("from Classroom_Entity where teacher.id = :uid and archived = true order by id desc",
                        Classroom_Entity.class)
                .setParameter("uid", userId)
                .getResultList();
        for (Classroom_Entity c : taughtArchived) {
            if (c != null && c.getId() != null) {
                merged.put(c.getId(), c);
            }
        }

        List<Classroom_Entity> enrolledArchived = currentSession()
                .createQuery("select cs.classroom from Class_Student_Entity cs " +
                             "where cs.student.id = :uid and cs.classroom.archived = true order by cs.classroom.id desc",
                        Classroom_Entity.class)
                .setParameter("uid", userId)
                .getResultList();
        for (Classroom_Entity c : enrolledArchived) {
            if (c != null && c.getId() != null) {
                merged.putIfAbsent(c.getId(), c);
            }
        }

        return new ArrayList<>(merged.values());
    }

    public boolean isStudentEnrolled(Integer classId, Integer studentId) {
        if (classId == null || studentId == null) {
            return false;
        }
        Long count = currentSession()
                .createQuery("select count(cs.id) from Class_Student_Entity cs " +
                             "where cs.classroom.id = :cid and cs.student.id = :sid " +
                             "and (cs.role is null or upper(cs.role) = 'STUDENT')", Long.class)
                .setParameter("cid", classId)
                .setParameter("sid", studentId)
                .uniqueResult();
        return count != null && count > 0;
    }

    public boolean isCoTeacher(Integer classId, Integer userId) {
        if (classId == null || userId == null) {
            return false;
        }
        Long count = currentSession()
                .createQuery("select count(cs.id) from Class_Student_Entity cs " +
                             "where cs.classroom.id = :cid and cs.student.id = :uid " +
                             "and upper(cs.role) = 'TEACHER'", Long.class)
                .setParameter("cid", classId)
                .setParameter("uid", userId)
                .uniqueResult();
        return count != null && count > 0;
    }

    public Class_Student_Entity findEnrollment(Integer classId, Integer userId) {
        if (classId == null || userId == null) {
            return null;
        }
        List<Class_Student_Entity> list = currentSession()
                .createQuery("from Class_Student_Entity cs where cs.classroom.id = :cid and cs.student.id = :uid",
                        Class_Student_Entity.class)
                .setParameter("cid", classId)
                .setParameter("uid", userId)
                .setMaxResults(1)
                .getResultList();
        return list.isEmpty() ? null : list.get(0);
    }

    public void enrollStudent(Class_Student_Entity enrollment) {
        if (enrollment != null) {
            Session s = currentSession();
            s.merge(enrollment);
            s.flush();
        }
    }

    public void removeStudentEnrollment(Integer classId, Integer studentId) {
        if (classId == null || studentId == null) {
            return;
        }
        Session s = currentSession();
        s.createQuery("delete from Class_Student_Entity cs where cs.classroom.id = :cid and cs.student.id = :sid")
         .setParameter("cid", classId)
         .setParameter("sid", studentId)
         .executeUpdate();
        s.flush();
    }

    public List<Class_Student_Entity> findStudentsInClass(Integer classId) {
        if (classId == null) {
            return Collections.emptyList();
        }
        List<Class_Student_Entity> rawList = currentSession()
                .createQuery("select cs from Class_Student_Entity cs join fetch cs.student " +
                             "where cs.classroom.id = :cid and (cs.role is null or upper(cs.role) = 'STUDENT') " +
                             "order by cs.id asc",
                        Class_Student_Entity.class)
                .setParameter("cid", classId)
                .getResultList();

        Map<Integer, Class_Student_Entity> uniqueByStudent = new LinkedHashMap<>();
        for (Class_Student_Entity cs : rawList) {
            if (cs != null && cs.getStudent() != null && cs.getStudent().getId() != null) {
                uniqueByStudent.putIfAbsent(cs.getStudent().getId(), cs);
            }
        }
        return new ArrayList<>(uniqueByStudent.values());
    }

    public List<Class_Student_Entity> findCoTeachersInClass(Integer classId) {
        if (classId == null) {
            return Collections.emptyList();
        }
        List<Class_Student_Entity> rawList = currentSession()
                .createQuery("select cs from Class_Student_Entity cs join fetch cs.student " +
                             "where cs.classroom.id = :cid and upper(cs.role) = 'TEACHER' " +
                             "order by cs.id asc",
                        Class_Student_Entity.class)
                .setParameter("cid", classId)
                .getResultList();

        Map<Integer, Class_Student_Entity> uniqueByUser = new LinkedHashMap<>();
        for (Class_Student_Entity cs : rawList) {
            if (cs != null && cs.getStudent() != null && cs.getStudent().getId() != null) {
                uniqueByUser.putIfAbsent(cs.getStudent().getId(), cs);
            }
        }
        return new ArrayList<>(uniqueByUser.values());
    }

    public void savePost(Post_Entity post) {
        if (post != null) {
            currentSession().merge(post);
        }
    }

    public void saveUser(User_Entity user) {
        if (user != null) {
            Session s = currentSession();
            s.merge(user);
            s.flush();
        }
    }

    public void deletePost(Integer postId) {
        if (postId != null) {
            Session s = currentSession();
            Post_Entity post = s.get(Post_Entity.class, postId);
            if (post != null) {
                s.remove(post);
            }
        }
    }

    public boolean existsTargetInClass(Integer classId, String targetType, Integer targetId) {
        if (classId == null || targetId == null || targetType == null) {
            return false;
        }
        String hql = "ASSIGNMENT".equalsIgnoreCase(targetType)
                ? "select count(a.id) from Assignment_Entity a where a.id = :tid and a.classroom.id = :cid"
                : "select count(p.id) from Post_Entity p where p.id = :tid and p.classroom.id = :cid";
        Long count = currentSession()
                .createQuery(hql, Long.class)
                .setParameter("tid", targetId)
                .setParameter("cid", classId)
                .uniqueResult();
        return count != null && count > 0;
    }

    public List<Post_Entity> findPostsByClassId(Integer classId) {
        if (classId == null) {
            return Collections.emptyList();
        }
        return currentSession()
                .createQuery("from Post_Entity p where p.classroom.id = :cid order by p.createdAt desc, p.id desc",
                        Post_Entity.class)
                .setParameter("cid", classId)
                .getResultList();
    }

    public void saveAssignment(Assignment_Entity assignment) {
        flushMerge(assignment);
    }

    public Assignment_Entity findAssignmentById(Integer assignmentId) {
        return assignmentId == null ? null : currentSession().get(Assignment_Entity.class, assignmentId);
    }

    public List<Assignment_Entity> findAssignmentsByClassId(Integer classId) {
        if (classId == null) {
            return Collections.emptyList();
        }
        return currentSession()
                .createQuery("from Assignment_Entity a where a.classroom.id = :cid order by a.id desc",
                        Assignment_Entity.class)
                .setParameter("cid", classId)
                .getResultList();
    }

    public void saveOrUpdateSubmission(Submission_Entity submission) {
        flushMerge(submission);
    }

    public void deleteSubmission(Integer submissionId) {
        flushDeleteById(Submission_Entity.class, submissionId);
    }

    public Submission_Entity findSubmissionById(Integer submissionId) {
        return submissionId == null ? null : currentSession().get(Submission_Entity.class, submissionId);
    }

    public List<Submission_Entity> findSubmissionsByClassId(Integer classId) {
        if (classId == null) {
            return Collections.emptyList();
        }
        return currentSession()
                .createQuery("from Submission_Entity s where s.assignment.classroom.id = :cid order by s.id desc",
                        Submission_Entity.class)
                .setParameter("cid", classId)
                .getResultList();
    }

    public void saveComment(Comment_Entity comment) {
        flushMerge(comment);
    }

    public Comment_Entity findCommentById(Integer commentId) {
        return commentId == null ? null : currentSession().get(Comment_Entity.class, commentId);
    }

    public List<Comment_Entity> findCommentsByClassId(Integer classId) {
        if (classId == null) {
            return Collections.emptyList();
        }
        return currentSession()
                .createQuery("from Comment_Entity c where c.classroom.id = :cid order by c.createdAt asc, c.id asc",
                        Comment_Entity.class)
                .setParameter("cid", classId)
                .getResultList();
    }

    public void deleteComment(Integer commentId) {
        if (commentId == null) {
            return;
        }
        Session s = currentSession();
        // အဲဒီ comment အောက်က reply တွေကိုပါ အရင်ဖျက်မယ်
        s.createQuery("delete from Comment_Entity c where c.parentCommentId = :pid")
         .setParameter("pid", commentId)
         .executeUpdate();
        flushDeleteById(Comment_Entity.class, commentId);
    }

    public Submission_Attachment_Entity findAttachmentById(Integer attachmentId) {
        return attachmentId == null ? null : currentSession().get(Submission_Attachment_Entity.class, attachmentId);
    }
    
    public void toggleCommentReaction(Integer commentId, Integer userId, String reactionType) {
        if (commentId == null || userId == null || reactionType == null) {
            return;
        }
        String type = reactionType.trim().toUpperCase();
        if (!"LOVE".equals(type) && !"HAHA".equals(type)) {
            return;
        }

        Session s = currentSession();
        List<Comment_Reaction_Entity> existingList = s
                .createQuery("from Comment_Reaction_Entity r where r.commentId = :cid and r.userId = :uid",
                        Comment_Reaction_Entity.class)
                .setParameter("cid", commentId)
                .setParameter("uid", userId)
                .setMaxResults(1)
                .getResultList();

        if (existingList.isEmpty()) {
            Comment_Reaction_Entity reaction = new Comment_Reaction_Entity();
            reaction.setCommentId(commentId);
            reaction.setUserId(userId);
            reaction.setReactionType(type);
            s.persist(reaction);
        } else {
            Comment_Reaction_Entity existing = existingList.get(0);
            if (type.equalsIgnoreCase(existing.getReactionType())) {
                // အတူတူထပ်နှိပ်ရင် Reaction ပြန်ဖြုတ်မယ်
                s.remove(existing);
            } else {
                // ❤️ ကနေ 😂 (သို့) 😂 ကနေ ❤️ ပြောင်းမယ်
                existing.setReactionType(type);
                s.merge(existing);
            }
        }
        s.flush();
    }

    public List<Comment_Reaction_Entity> findReactionsByCommentIds(List<Integer> commentIds) {
        if (commentIds == null || commentIds.isEmpty()) {
            return Collections.emptyList();
        }
        return currentSession()
                .createQuery("from Comment_Reaction_Entity r where r.commentId in (:ids)",
                        Comment_Reaction_Entity.class)
                .setParameterList("ids", commentIds)
                .getResultList();
    }
}