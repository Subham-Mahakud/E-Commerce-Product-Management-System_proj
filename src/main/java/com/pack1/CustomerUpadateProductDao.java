package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class CustomerUpadateProductDao 
{
	public String upadateQuantity(String pcode, String preq)
	{
		Connection con=DBConnect.connect();
		try
		{
			PreparedStatement pstmt=con.prepareStatement("Select PQTY from product where pcode=?");
			pstmt.setString(1, pcode);
			ResultSet rs = pstmt.executeQuery();
			int req=Integer.parseInt(preq);
			int qty=0;
			if(rs.next())
			{
				qty=Integer.parseInt(rs.getString("PQTY"));
			}
			if(qty==0)
			{
				return "Product is empty, please visit again";
			}
			else if(req>qty)
			{
				return "Your request quantity exceds then available quantity";
			}
			else
			{
				qty-=req;
				PreparedStatement pstmt2=con.prepareStatement("update product set pqty=? where pcode=?");
				pstmt2.setString(1, Integer.toString(qty));
				pstmt2.setString(2, pcode);
				int i=pstmt2.executeUpdate();
				if(i>0)
				{
					return "Order placed successfully!!!";
				}
				else
				{
					return "Order couldn't placed successfully!!!";
				}
			}
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
			return "Order couldn't placed successfully!!!";
		}
		
	}
}
