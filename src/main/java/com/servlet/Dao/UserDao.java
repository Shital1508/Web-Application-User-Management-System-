package com.servlet.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import com.servlet.Utility.JDBCConnection;
import com.servlet.entity.User;

public class UserDao {

	Connection con=JDBCConnection.getConnection();
	
	public String saveUser(User user)
	{
		try
		{
			PreparedStatement pst=con.prepareStatement("insert into users values(?,?,?,?,?)");
			pst.setString(1,user.getName());
			pst.setString(2, user.getEmail());
			pst.setString(3, user.getPassword());
			pst.setString(4,user.getCity());
			pst.setString(5,user.getGender());
			
			pst.execute();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return "user register successfully";
	}
	
	public boolean loginUser(String email,String Password)
	{
		try
		{
			PreparedStatement pst=con.prepareStatement("select email, password from users where email=? and password=?");
			pst.setString(1,email);
			pst.setString(2, Password);
			
			ResultSet rs=pst.executeQuery();
			if(rs.next())
			{
				return true;
			}
			else
			{
				return false;
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		return false;
	}
	
	
	public ResultSet loginUser1(String email, String Password)
	{
		ResultSet rs=null;
		try
		{
			PreparedStatement pst=con.prepareStatement("select * from users where email=? and password=?");
			pst.setString(1,email);
			pst.setString(2, Password);
			
		    rs=pst.executeQuery();
			
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return rs;
	}
	
	public ArrayList<User> getAllUsers() {
		
		ArrayList<User> users=new ArrayList<User>();
		
		try
		{
			Statement st=con.createStatement();
			
			ResultSet rs=st.executeQuery("select * from users");
			
			while(rs.next())
			{
				String name=rs.getString("name");
				String email=rs.getString("email");
				String password=rs.getString("password");
				String city=rs.getString("city");
				String gender=rs.getString("gender");
				
				User user=new User(name,email,password,city,gender);
				
				users.add(user);
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		return users;
	}
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
}
