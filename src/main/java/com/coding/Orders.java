package com.coding;

import jakarta.persistence.*;

@Entity
@Table(name = "orders")  
public class Orders {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String date;
    private String ordername;
    private int quantity;

    @ManyToOne
    @JoinColumn(name = "user_id") 
    private Registerdata user;

    public Orders() {}

    public Orders(String date, String ordername, int quantity, Registerdata user) {
        this.date = date;
        this.ordername = ordername;
        this.quantity = quantity;
        this.user = user;
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }

    public String getOrdername() { return ordername; }
    public void setOrdername(String ordername) { this.ordername = ordername; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public Registerdata getUser() { return user; }
    public void setUser(Registerdata user) { this.user = user; }

    @Override
    public String toString() {
        return "Orders [id=" + id + ", ordername=" + ordername + ", quantity=" + quantity + "]";
    }
}
