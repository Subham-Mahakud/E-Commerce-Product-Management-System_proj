package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class ViewCustomerProductDao 
{
	public ArrayList<ProductBean> viewProduct()
	{
		ArrayList<ProductBean> al=null;
		try
		{
			al=new ArrayList<ProductBean>();
			Connection con=DBConnect.connect();
			PreparedStatement pstmt=con.prepareStatement("select * from product");
			ResultSet rs=pstmt.executeQuery();
			while(rs.next())
			{
				ProductBean pbean=new ProductBean();
				pbean.setProductCode(rs.getString(1));
				pbean.setProductName(rs.getString(2));
				pbean.setProductCompany(rs.getString(3));
				pbean.setProductPrice(rs.getString(4));
				pbean.setProductQuantity(rs.getString(5));
				
				al.add(pbean);
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		
		return al;
	}
}
