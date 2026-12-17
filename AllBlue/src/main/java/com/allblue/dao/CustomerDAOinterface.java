package com.allblue.dao;

import java.util.List;

import com.allblue.model.Customer;
import com.allblue.model.Episode;
import com.allblue.model.Login;

public interface CustomerDAOinterface {
	public String InsertCustomer(Customer c);
	public String SetCustomerByUsername(Login l);
	public List<Episode> getEpisodesByAnimeId(int animeId);

}
