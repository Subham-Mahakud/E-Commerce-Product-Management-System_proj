package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class DeleteProductDao 
{
	public int deleteProduct(String pcode)
	{
		Connection con=DBConnect.connect();
		int rowCount=0;
		try
		{
			PreparedStatement pstmt=con.prepareStatement("delete from product where pcode=?");
			pstmt.setString(1, pcode);
			rowCount= pstmt.executeUpdate();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return rowCount;
	}
}
