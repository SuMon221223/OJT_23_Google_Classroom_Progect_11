package com.Spring.Repository;

import com.Spring.Entity.User_Settings_Entity;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

@Repository
@Transactional
public class User_Settings_Repository {

    private final SessionFactory sessionFactory;

    public User_Settings_Repository(SessionFactory sessionFactory) {
        this.sessionFactory = sessionFactory;
    }

    private Session currentSession() {
        return sessionFactory.getCurrentSession();
    }

    public User_Settings_Entity getOrCreate(Integer userId) {
        if (userId == null) return null;
        Session s = currentSession();
        User_Settings_Entity settings = s.get(User_Settings_Entity.class, userId);
        if (settings == null) {
            settings = new User_Settings_Entity();
            settings.setUserId(userId);
            s.persist(settings);
            s.flush();
        }
        return settings;
    }

    public void save(User_Settings_Entity settings) {
        if (settings == null || settings.getUserId() == null) return;
        Session s = currentSession();
        s.merge(settings);
        s.flush();
    }

    // Notification မပို့ခင် ဒီ User က လက်ခံမလား စစ်ပေးမယ့် Helper
    @Transactional(readOnly = true)
    public boolean canReceiveNotification(Integer userId, Integer classId, String type) {
        if (userId == null) return false;
        User_Settings_Entity st = currentSession().get(User_Settings_Entity.class, userId);
        if (st == null) return true; // Settings မပြင်ရသေးရင် Default အကုန်ပို့မယ်

        // Class Mute စစ်မယ်
        if (classId != null && st.getMutedClassIds() != null && !st.getMutedClassIds().isBlank()) {
            Set<String> muted = new HashSet<>(Arrays.asList(st.getMutedClassIds().split(",")));
            if (muted.contains(String.valueOf(classId))) {
                return false;
            }
        }

        // Type အလိုက် Toggle စစ်မယ်
        if ("ANNOUNCEMENT".equalsIgnoreCase(type)) return st.isNotifyAnnouncements();
        if ("ASSIGNMENT".equalsIgnoreCase(type)) return st.isNotifyAssignments();
        if ("GRADE".equalsIgnoreCase(type)) return st.isNotifyGrades();
        if ("COMMENT".equalsIgnoreCase(type)) return st.isNotifyComments();
        return true;
    }
}