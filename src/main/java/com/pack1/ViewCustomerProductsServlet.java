package com.pack1;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/view2")
public class ViewCustomerProductsServlet extends HttpServlet
{
	@Override
	public void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException
	{
		HttpSession session=req.getSession(false);
		if(session==null)
		{
			req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
		}
		ArrayList<ProductBean> al=new ViewCustomerProductDao().viewProduct();
		session.setAttribute("Products", al);
		req.getRequestDispatcher("CustomerViewProduct.jsp").forward(req, res);
		
	}
}
