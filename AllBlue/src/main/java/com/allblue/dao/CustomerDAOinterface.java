package com.allblue.dao;

import com.allblue.model.Customer;
import com.allblue.model.Login;

public interface CustomerDAOinterface {
	public String InsertCustomer(Customer c);
	public String SetCustomerByUsername(Login l);

}
