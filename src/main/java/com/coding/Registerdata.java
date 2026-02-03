package com.coding;


 
import java.util.List;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;

@Entity
public class Registerdata {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int id;
	
	private String email;
	
	private String fullname;
	
	private String phonenumber;
	
	private String password;
	
	
	@OneToMany(mappedBy = "user")
	private List<Orders> orders;
	

	public Registerdata() {
 
	}
	
	
	
	 public Registerdata(String email, String fullname, String phonenumber, String password) {
	        this.email = email;
	        this.fullname = fullname;
	        this.phonenumber = phonenumber;
	        this.password = password;
	         
	    }
	 




	public Registerdata(int id, String email, String fullname, String phonenumber, String password,
			List<Orders> orders) {
		super();
		this.id = id;
		this.email = email;
		this.fullname = fullname;
		this.phonenumber = phonenumber;
		this.password = password;
		this.orders = orders;
	}




	public int getId() {
		return id;
	}




	public void setId(int id) {
		this.id = id;
	}




	public String getEmail() {
		return email;
	}




	public void setEmail(String email) {
		this.email = email;
	}




	public String getFullname() {
		return fullname;
	}




	public void setFullname(String fullname) {
		this.fullname = fullname;
	}




	public String getPhonenumber() {
		return phonenumber;
	}




	public void setPhonenumber(String phonenumber) {
		this.phonenumber = phonenumber;
	}




	public String getPassword() {
		return password;
	}




	public void setPassword(String password) {
		this.password = password;
	}




	public List<Orders> getOrders() {
		return orders;
	}




	public void setOrders(List<Orders> orders) {
		this.orders = orders;
	}




	
	@Override
	public String toString() {
	    return "Registerdata [id=" + id + ", email=" + email + ", fullname=" + fullname + "]";
	}

	
	

}