package com.servlet.service;

import java.sql.ResultSet;
import java.util.ArrayList;

import com.servlet.Dao.UserDao;
import com.servlet.entity.User;

public class UserService {
	
	UserDao dao=new UserDao();
	
	public String saveUser(User user)
	{
		return dao.saveUser(user);
	}
	
	public boolean loginUser(String email, String password)
	{
		return dao.loginUser(email, password);
	}
	
	public ResultSet loginUser1(String email, String password)
	{
		return dao.loginUser1(email, password);
	}
	
	public ArrayList<User> getAllUser()
	{
		return dao.getAllUsers();
	}
	
}
