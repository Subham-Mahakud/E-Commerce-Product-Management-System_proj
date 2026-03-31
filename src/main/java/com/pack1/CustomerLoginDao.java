package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class CustomerLoginDao 
{
	public CustomerBean verifyLogin(String name, String password)
	{
		CustomerBean cbean=null;
		try
		{
			cbean=new CustomerBean();
			Connection con=DBConnect.connect();
			PreparedStatement pstmt=con.prepareStatement("select * from customer where uname=? and password=?");
			pstmt.setString(1, name);
			pstmt.setString(2, password);
			
			ResultSet rs=pstmt.executeQuery();
			while(rs.next())
			{
				cbean.setCustomerName(rs.getString(1));
				cbean.setPassword(rs.getString(2));
				cbean.setFirstName(rs.getString(3));
				cbean.setLastname(rs.getString(4));
				cbean.setAddress(rs.getString(5));
				cbean.setMail(rs.getString(6));
				cbean.setPhone(rs.getString(7));
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		return cbean;
	}
}
