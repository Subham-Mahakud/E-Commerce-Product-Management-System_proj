package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class AddProductDao 
{
	public int insertProduct(ProductBean pbean) throws Exception
	{
		int rowCount=0;
		try
		{
			Connection con=DBConnect.connect();
			PreparedStatement pstmt=con.prepareStatement("insert into product (pcode, pname, pcompany, price, pqty) values (?, ?, ?, ?, ?)");
			pstmt.setString(1, pbean.getProductCode());
			pstmt.setString(2, pbean.getProductName());
			pstmt.setString(3, pbean.getProductCompany());
			pstmt.setString(4, pbean.getProductPrice());
			pstmt.setString(5, pbean.getProductQuantity());
			
			rowCount=pstmt.executeUpdate();
		}
		catch(Exception e)
		{
			//e.printStackTrace();
			throw e;
		}
		
		
		
		return rowCount;
	}
}
