package com.pack1;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/update")
public class UpdateProductServlet extends HttpServlet
{
	@Override
	public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException
	{
		HttpSession session=req.getSession(false);
		if(session==null)
		{
			req.getRequestDispatcher("AdminLogin.html").forward(req, res);
		}
		else
		{
			String pcode=req.getParameter("pcode");
			ArrayList<ProductBean> al=(ArrayList<ProductBean>)session.getAttribute("ProductList");
			Iterator<ProductBean> itr=al.iterator();
			ProductBean pb=null;
			while(itr.hasNext())
			{
				pb=itr.next();
				if(pcode.equals(pb.getProductCode()))
				{
					break;
				}
			}
			pb.setProductPrice(req.getParameter("price"));
			pb.setProductQuantity(req.getParameter("pqty"));
			int row=new UpdateProductDao().updateProduct(pb);
			if(row>0)
			{
				req.setAttribute("msg", "Product inventory updated successfully");
				req.getRequestDispatcher("UpdateProduct.jsp").forward(req, res);
			}
			else
				throw new RuntimeException("Product inventory updation failed!!");
		}
	}
}
