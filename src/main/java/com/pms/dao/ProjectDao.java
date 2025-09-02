package com.pms.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.pms.entity.Project;
import com.pms.util.HibernateUtil;

public class ProjectDao {
    public void save(Project p) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        s.save(p);
        tx.commit();
        s.close();
    }

    public void update(Project p) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        s.update(p);
        tx.commit();
        s.close();
    }

    public void delete(int id) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        Project p = s.get(Project.class, id);
        if (p != null) s.delete(p);
        tx.commit();
        s.close();
    }

    public Project findById(int id) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Project p = s.get(Project.class, id);
        s.close();
        return p;
    }

    public List<Project> findByUserId(int userId) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Query<Project> q = s.createQuery("from Project where user.id=:uid order by createdAt desc", Project.class);
        q.setParameter("uid", userId);
        List<Project> list = q.list();
        s.close();
        return list;
    }

    public List<Project> findAll() {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Query<Project> q = s.createQuery("from Project order by createdAt desc", Project.class);
        List<Project> list = q.list();
        s.close();
        return list;
    }
}
