package com.allblue.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import com.allblue.dao.CustomerDAO;
import com.allblue.model.Episode;


@WebServlet("/WatchController")
public class WatchController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		int animeId = Integer.parseInt(request.getParameter("id"));
		CustomerDAO cd = new CustomerDAO();
		List<Episode> episodes = cd.getEpisodesByAnimeId(animeId);

		request.setAttribute("episodes", episodes);
		request.getRequestDispatcher("watch.jsp").forward(request, response);
	}

}
