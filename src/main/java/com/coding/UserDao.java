package com.coding;

import java.util.ArrayList;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import jakarta.persistence.NoResultException;

public class UserDao {
    
    private List<Registerdata> users = new ArrayList<>();

    public void saveUser(Registerdata user) {
        Session session = Hibernateutil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.persist(user);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        } finally {
            session.close();
        }
    }
    
    public boolean validateUser(String email, String password) {
        try {
            Session session = Hibernateutil.getSessionFactory().openSession();
            Query<Registerdata> query = session.createQuery(
                "FROM Registerdata WHERE email = :email AND password = :password", 
                Registerdata.class
            );
            query.setParameter("email", email);
            query.setParameter("password", password);
            
            Registerdata user = query.uniqueResult();
            session.close();
            return user != null;
        } catch (NoResultException e) {
            return false;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public Registerdata getUserByEmail(String email) {
        try {
            Session session = Hibernateutil.getSessionFactory().openSession();
            Query<Registerdata> query = session.createQuery(
                "FROM Registerdata WHERE email = :email", 
                Registerdata.class
            );
            query.setParameter("email", email);
            Registerdata user = query.uniqueResult();
            session.close();
            return user;
        } catch (NoResultException e) {
            return null;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    
  
}