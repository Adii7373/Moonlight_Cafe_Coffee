package com.coding;

import java.util.List;

import javax.annotation.PostConstruct;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.springframework.stereotype.Component;

@Component
public class DataInitializaer {
	
	@PostConstruct
	public void initDate()
	{
		Session session = Hibernateutil.getSessionFactory().openSession();
		Transaction tx = session.beginTransaction();
		
		List<Coffee> list = session.createQuery("FROM Coffee",Coffee.class).list();
		
		if(list.isEmpty())
		{
			System.out.println("Inserting defulat coffee data...");
			
			String[][] coffees = {
					{"Espresso","180"},
					{"Caramel latte","220"},
					{"Macchiato","200"},
					{"Cholcate Mocha","240"},
					{"Lunca Speical","280"},
					{"Starry Night","260"},
					{"Affogato","499"},
					{"Americano","399"},
					{"Cafe AuLait","449"},
					{"Cafe Cubano","499"},
					{"Cappuccino","479"},
					{"Cortado","429"},
					{"Dalgona Coffee","549"},
					{"Espresso","349"}
					
					
			
		};
		
		for(String[]c :coffees)
		{
			Coffee coffee = new Coffee();
			coffee.setName(c[0]); // First Value name
			coffee.setPrice(Double.parseDouble(c[1])); // Second Value Price
			session.persist(coffee);
			
		}
	}
	
	else
	{
	System.out.println("Coffee data alreayd exists");	
	}
	tx.commit();
	session.close();
	}
}
