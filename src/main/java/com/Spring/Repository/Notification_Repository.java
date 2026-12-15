package com.Spring.Repository;

import com.Spring.Entity.Notification_Entity;
import java.time.LocalDateTime;
import java.util.Collections;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

@Repository
@Transactional
public class Notification_Repository {

    private final SessionFactory sessionFactory;

    public Notification_Repository(SessionFactory sessionFactory) {
        this.sessionFactory = sessionFactory;
    }

    private Session currentSession() {
        return sessionFactory.getCurrentSession();
    }

    public void saveNotification(Integer userId, Integer classId, String message, String linkUrl) {
        if (userId == null || message == null || message.isBlank()) {
            return;
        }
        Notification_Entity n = new Notification_Entity();
        n.setUserId(userId);
        n.setClassId(classId);
        n.setMessage(message.trim());
        n.setLinkUrl(linkUrl);
        n.setRead(false);
        n.setCreatedAt(LocalDateTime.now());
        Session s = currentSession();
        s.persist(n);
        s.flush();
    }

    @Transactional(readOnly = true)
    public List<Notification_Entity> findByUserId(Integer userId) {
        if (userId == null) {
            return Collections.emptyList();
        }
        return currentSession()
                .createQuery("from Notification_Entity n where n.userId = :uid order by n.createdAt desc, n.id desc",
                        Notification_Entity.class)
                .setParameter("uid", userId)
                .setMaxResults(5)
                .getResultList();
    }

    @Transactional(readOnly = true)
    public long countUnreadByUserId(Integer userId) {
        if (userId == null) {
            return 0L;
        }
        Long count = currentSession()
                .createQuery("select count(n.id) from Notification_Entity n where n.userId = :uid and n.read = false",
                        Long.class)
                .setParameter("uid", userId)
                .uniqueResult();
        return count != null ? count : 0L;
    }

    @Transactional(readOnly = true)
    public Notification_Entity findById(Integer id) {
        return id == null ? null : currentSession().get(Notification_Entity.class, id);
    }

    // ဖတ်လိုက်ရင် မဖျက်ဘဲ Read (true) အဖြစ်ပဲ ပြောင်းမယ်
    public void markAsRead(Integer id, Integer userId) {
        if (id == null || userId == null) {
            return;
        }
        Session s = currentSession();
        s.createQuery("update Notification_Entity n set n.read = true where n.id = :id and n.userId = :uid")
         .setParameter("id", id)
         .setParameter("uid", userId)
         .executeUpdate();
        s.flush();
    }

    // Mark all read နှိပ်ရင် မဖတ်ရသေးတာအားလုံး Read (true) ပြောင်းမယ်
    public void markAllAsRead(Integer userId) {
        if (userId == null) {
            return;
        }
        Session s = currentSession();
        s.createQuery("update Notification_Entity n set n.read = true where n.userId = :uid and n.read = false")
         .setParameter("uid", userId)
         .executeUpdate();
        s.flush();
    }

    // Delete နှိပ်မှ Database ထဲက အကုန်ဖျက်မယ်
    public void deleteAllByUserId(Integer userId) {
        if (userId == null) {
            return;
        }
        Session s = currentSession();
        s.createQuery("delete from Notification_Entity n where n.userId = :uid")
         .setParameter("uid", userId)
         .executeUpdate();
        s.flush();
    }
}