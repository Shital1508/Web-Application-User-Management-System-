package com.servlet;

import java.io.IOException;
import java.util.ArrayList;

import com.servlet.entity.User;
import com.servlet.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/all-users")
public class GetAllUsersServlet extends HttpServlet {

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		UserService service=new UserService();
		
		ArrayList<User> users=service.getAllUser();
		
		req.setAttribute("users",users);
		
		req.getRequestDispatcher("all-users.jsp").forward(req, resp);
	}
	
}
