package com.coding;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

public class CoffeeDao {
	public List<Coffee> getAllCoffeesByMaxPrice(double maxPrice) {
	    List<Coffee> list = null;

	    try (Session session = Hibernateutil.getSessionFactory().openSession()) {
	        Transaction tx = session.beginTransaction();

	        System.out.println("Fetching coffees with maxPrice = " + maxPrice);

	        Query<Coffee> query = session.createQuery("FROM Coffee WHERE price <= :maxPrice", Coffee.class);
	        query.setParameter("maxPrice", maxPrice);
	        list = query.list();

	        System.out.println("Fetched " + list.size() + " coffees");

	        tx.commit();
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}

	

}
