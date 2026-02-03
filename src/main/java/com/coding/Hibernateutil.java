package com.coding;

import java.util.Properties;

import org.hibernate.SessionFactory;
import org.hibernate.boot.registry.StandardServiceRegistryBuilder;
import org.hibernate.cfg.Configuration;
import org.hibernate.cfg.Environment;

public class Hibernateutil {
    
    private static SessionFactory sessionFactory;
    
    public static SessionFactory getSessionFactory() {
        if(sessionFactory == null) {
            try {
                Configuration configuration = new Configuration();
                
                // Hibernate settings 
                Properties settings = new Properties();
                settings.put(Environment.DRIVER, "com.mysql.cj.jdbc.Driver");
                settings.put(Environment.URL, "jdbc:mysql://localhost:3306/Coffee");
                settings.put(Environment.USER, "root");
                settings.put(Environment.PASS, "root");
                settings.put(Environment.DIALECT, "org.hibernate.dialect.MySQL8Dialect"); // Updated dialect
                settings.put(Environment.SHOW_SQL, "true");
                settings.put(Environment.HBM2DDL_AUTO, "update");
                settings.put(Environment.C3P0_MIN_SIZE, 5); // Connection pool settings
                settings.put(Environment.C3P0_MAX_SIZE, 20);
                settings.put(Environment.C3P0_TIMEOUT, 300);
                
                configuration.setProperties(settings);
                configuration.addAnnotatedClass(Registerdata.class);
                configuration.addAnnotatedClass(Orders.class);
                configuration.addAnnotatedClass(Coffee.class);
                
                StandardServiceRegistryBuilder registry = new StandardServiceRegistryBuilder()
                    .applySettings(configuration.getProperties());
                
                sessionFactory = configuration.buildSessionFactory(registry.build());
                
            } catch (Exception e) {
                e.printStackTrace();
                throw new ExceptionInInitializerError("Initial SessionFactory creation failed." + e);
            }
        }
        return sessionFactory;
    }
    
    public static void shutdown() {
        if(sessionFactory != null) {
            sessionFactory.close();
        }
    }
}