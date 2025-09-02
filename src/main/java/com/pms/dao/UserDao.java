package com.pms.dao;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.pms.entity.User;
import com.pms.util.HibernateUtil;

public class UserDao {
    public void save(User u) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        s.save(u);
        tx.commit();
        s.close();
    }

    public User findByEmailAndPassword(String email, String password) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Query<User> q = s.createQuery("from User where email=:e and password=:p", User.class);
        q.setParameter("e", email);
        q.setParameter("p", password);
        User u = q.uniqueResult();
        s.close();
        return u;
    }

    public User findById(int id) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        User u = s.get(User.class, id);
        s.close();
        return u;
    }
}
