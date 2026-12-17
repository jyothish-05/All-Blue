package com.allblue.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.allblue.dao.CustomerDAO;
import com.allblue.model.Customer;


@WebServlet("/CustomerController")
public class CustomerController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		System.out.println("All Blue is running successfully");
		
		String username = request.getParameter("username");
		String firstname = request.getParameter("firstname");
		String lastname  = request.getParameter("lastname");
		String email = request.getParameter("email");				
		String password = request.getParameter("password");
		
		Customer c = new Customer();
		c.setUsername(username);
		c.setFirstname(firstname);
		c.setLastname(lastname);
		c.setEmail(email);
		c.setPassword(password);
		
		CustomerDAO cd = new CustomerDAO();
		cd.InsertCustomer(c);
	}

}
