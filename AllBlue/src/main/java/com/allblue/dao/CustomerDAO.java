package com.allblue.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.allblue.model.Customer;
import com.allblue.utility.DBconnection;

public class CustomerDAO implements CustomerDAOinterface {
  Connection con = null;
  String status = "fail";

	public String InsertCustomer(Customer c) {
		try {
			con = DBconnection.getConnection();
			PreparedStatement ps = con.prepareStatement("insert into customer values(?,?,?,?,?)");
			ps.setString(1, c.getUsername());
			ps.setString(2,c.getFirstname());
			ps.setString(3, c.getFirstname());
			ps.setString(4,c.getEmail());
			ps.setString(5,c.getPassword());
			
			int n = ps.executeUpdate();
			if(n>0) {
				status = "success";
			}
		}catch (Exception e) {
			System.out.println(e);
		}
		return status;
	}



}
