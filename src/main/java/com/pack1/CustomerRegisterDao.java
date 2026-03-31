package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class CustomerRegisterDao 
{
	public int registerUser(CustomerBean cbean)
	{
		int rowCount=0;
		try
		{
			Connection con=DBConnect.connect();
			PreparedStatement pstmt=con.prepareStatement("insert into customer values(?, ?, ?, ?, ?, ?, ?)");
			pstmt.setString(1, cbean.getCustomerName());
			pstmt.setString(2, cbean.getPassword());
			pstmt.setString(3, cbean.getFirstName());
			pstmt.setString(4, cbean.getLastname());
			pstmt.setString(5, cbean.getAddress());
			pstmt.setString(6, cbean.getMail());
			pstmt.setString(7, cbean.getPhone());
			
			rowCount=pstmt.executeUpdate();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		
		
		return rowCount;
	}
	
}
