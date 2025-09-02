package com.pms.dao;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.pms.entity.Admin;
import com.pms.util.HibernateUtil;

public class AdminDao {
    public void save(Admin a) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        s.save(a);
        tx.commit();
        s.close();
    }

    public Admin findByUsernameAndPassword(String username, String password) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Query<Admin> q = s.createQuery("from Admin where username=:u and password=:p", Admin.class);
        q.setParameter("u", username);
        q.setParameter("p", password);
        Admin a = q.uniqueResult();
        s.close();
        return a;
    }
}

