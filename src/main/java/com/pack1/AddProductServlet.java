package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/aps")
public class AddProductServlet extends HttpServlet 
{
	private static final long serialVersionUID = 1L;

	@Override
	public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException
	{
		HttpSession session=req.getSession(false);
		
		try
		{
			if(session==null)
			{
				req.getRequestDispatcher("AdminLogin.html").forward(req, res);
			}
			else
			{
				ProductBean pb=new ProductBean();
				
				pb.setProductCode(req.getParameter("pcode"));
				pb.setProductName(req.getParameter("pname"));
				pb.setProductCompany(req.getParameter("pcmp"));
				pb.setProductPrice(req.getParameter("pPrice"));
				pb.setProductQuantity(req.getParameter("pqty"));
				
				int rowCount=new AddProductDao().insertProduct(pb);
				if(rowCount>0)
				{
					req.setAttribute("msg", "product added to the inventoy");
					req.getRequestDispatcher("AddProduct.jsp").forward(req, res);
				}
				/*else
				{
					throw new RuntimeException("Product could not added");
				}*/
			}
		}
		catch(Exception e)
		{
			req.setAttribute("msg", "Duplicate product ID's are not allowed");
			req.getRequestDispatcher("Error.jsp").forward(req, res);
		}
	
		
	}
}
