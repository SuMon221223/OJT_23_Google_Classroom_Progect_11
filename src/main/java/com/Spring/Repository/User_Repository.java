package com.Spring.Repository;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.stereotype.Repository;
import com.Spring.Entity.User_Entity;

@Repository
public class User_Repository {

    private final SessionFactory sessionFactory;

    public User_Repository(SessionFactory sessionFactory) {
        this.sessionFactory = sessionFactory;
    }

    public User_Entity findById(Integer id) {
        if (id == null) {
            return null;
        }
        return sessionFactory.getCurrentSession().get(User_Entity.class, id);
    }

    public User_Entity findByEmail(String email) {
        Session session = sessionFactory.getCurrentSession();
        Query<User_Entity> query = session.createQuery(
                "FROM User_Entity WHERE email = :email", User_Entity.class);
        query.setParameter("email", email);
        return query.uniqueResult();
    }

    public void save(User_Entity user) {
        sessionFactory.getCurrentSession().save(user);
    }

    public void update(User_Entity user) {
        sessionFactory.getCurrentSession().update(user);
    }
}