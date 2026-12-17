package com.allblue.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.allblue.model.Customer;
import com.allblue.model.Episode;
import com.allblue.model.Login;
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
	
	
	public String SetCustomerByUsername(Login l) {
		try {
			con = DBconnection.getConnection();
			PreparedStatement ps = con.prepareStatement("select * from customer where username = ? and password = ?");
			ps.setString(1, l.getUsername());
			ps.setString(2, l.getPassword());
			
			ResultSet rs = ps.executeQuery();
			int count = 0;
			while(rs.next()) {
				count++;
			}
			if(count>0) {
				status = "success";
			}
		}catch(Exception e) {
			System.out.println(e);
		}
		
		return status;
	}
	
	public List<Episode> getEpisodesByAnimeId(int animeId) {
        List<Episode> episodeList = new ArrayList<>();
        String sql = "SELECT * FROM episodes WHERE anime_id = ? ORDER BY episode_number ASC";

        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, animeId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Episode ep = new Episode();
                ep.setEpisodeId(rs.getInt("episode_id"));
                ep.setAnimeId(rs.getInt("anime_id"));
                ep.setEpisodeNumber(rs.getInt("episode_number"));
                ep.setEpisodeTitle(rs.getString("episode_title"));
                ep.setVideoUrl(rs.getString("video_url"));
                episodeList.add(ep);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return episodeList;
    }



}
