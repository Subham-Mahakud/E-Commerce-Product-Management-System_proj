package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class AdminLoginDao
{
	public AdminBean checkAdminLogin(String uname, String upwd)
	{
		AdminBean abean=null;
		try
		{
			Connection con=DBConnect.connect();
			PreparedStatement pstmt=con.prepareStatement("select * from ADMIN where uname=? and password=?");
			pstmt.setString(1, uname);
			pstmt.setString(2, upwd);
			ResultSet rs=pstmt.executeQuery();
			
			while(rs.next())
			{
				abean=new AdminBean();
				abean.setAdminName(rs.getString(1));
				abean.setAdminPassword(rs.getString(2));
				abean.setAdminFname(rs.getString(3));
				abean.setAdminLname(rs.getString(4));
				abean.setAdminAddress(rs.getString(5));
				abean.setAdminMail(rs.getString(6));
				abean.setAdminPhone(rs.getString(7));
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return abean;
	}
}
