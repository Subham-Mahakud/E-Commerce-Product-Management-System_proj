package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class ViewProductDao 
{
	ArrayList<ProductBean> products;
	
	public ArrayList<ProductBean> viewProduct()
	{
		
		try
		{
			Connection con=DBConnect.connect();
			PreparedStatement pstmt=con.prepareStatement("select * from product");
			ResultSet rs=pstmt.executeQuery();
			products=new ArrayList<ProductBean>();
			while(rs.next())
			{
				ProductBean bean=new ProductBean();
				bean.setProductCode(rs.getString(1));
				bean.setProductName(rs.getString(2));
				bean.setProductCompany(rs.getString(3));
				bean.setProductPrice(rs.getString(4));
				bean.setProductQuantity(rs.getString(5));
				
				products.add(bean);
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		return products;
	}
}
