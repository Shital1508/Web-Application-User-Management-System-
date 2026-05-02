package com.servlet;

import java.io.IOException;
import java.sql.ResultSet;

import com.servlet.entity.User;
import com.servlet.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/do-login")
public class LoginServlet extends HttpServlet {

	
	
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
		String email=req.getParameter("email");
		String password=req.getParameter("password");
		
		UserService service=new UserService();
		boolean result=service.loginUser(email, password);
		
		ResultSet rs=service.loginUser1(email, password);
		
		try
		{
			if(rs.next())
			{
				String name=rs.getString("name");
				String useremail=rs.getString("email");
				String userpassword=rs.getString("password");
				String city=rs.getString("city");
				String gender=rs.getString("gender");
				
				User user=new User(name,useremail,userpassword,city,gender);
				
				req.setAttribute("user", user);
				
				req.getRequestDispatcher("profile.jsp").forward(req, resp);
			}
			else
			{
				req.setAttribute("msg","Incorrect Email and Password");
				req.getRequestDispatcher("login.jsp").include(req, resp);
			}
				
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		
		
//		if(result==true)
//		{
//			req.setAttribute("msg","Login Successful");
//			req.getRequestDispatcher("profile.jsp").forward(req, resp);
//		}
//		else
//		{
//			req.setAttribute("msg","Incorrect email and Password");
//			req.getRequestDispatcher("login.jsp").include(req, resp);
//		}
//		
		
		
		
		
		
		
		
		
		
		
		
		
//		System.out.println("Service method called");
		
		
		
		
		
		
		
		
		
		
		
//		if(result==true)
//		{
//			req.getRequestDispatcher("profile.jsp").forward(req, resp);
//		}
//		else
//		{
//			req.setAttribute("msg","Invalid Credentials! Please try agian");
//			req.getRequestDispatcher("Login.jsp").include(req, resp);
//		}
//		
	}
	
	
}
