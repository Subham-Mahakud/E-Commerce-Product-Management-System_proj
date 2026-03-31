package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class UpdateProductDao 
{
	public int updateProduct(ProductBean pbean)
	{
		int rowCount=0;
		try
		{
			Connection con=DBConnect.connect();
			PreparedStatement pstmt=con.prepareStatement("update product set price=?, pqty=? where pcode=?");
			pstmt.setString(1, pbean.getProductPrice());
			pstmt.setString(2, pbean.getProductQuantity());
			pstmt.setString(3, pbean.getProductCode());
			
			rowCount=pstmt.executeUpdate();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return rowCount;
	}
}
