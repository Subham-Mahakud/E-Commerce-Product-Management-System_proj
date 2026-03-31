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

@WebServlet("/edit")
public class EditProductServlet extends HttpServlet
{
	@Override
	public void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException
	{
		HttpSession session=req.getSession(false);
		if(session==null)
		{
			req.getRequestDispatcher("AdminLogin.html").forward(req, res);
		}
		else
		{
			String pcode=req.getParameter("pcode");
			ArrayList<ProductBean> products=(ArrayList<ProductBean>)session.getAttribute("ProductList");
			Iterator<ProductBean> itr=products.iterator();
			ProductBean bean=null;
			while(itr.hasNext())
			{
				bean=itr.next();
				if(pcode.equals(bean.getProductCode()))
				{
					break;
				}
				
			}
			req.setAttribute("pbitem", bean);
			req.getRequestDispatcher("EditProduct.jsp").forward(req, res);
		}
	}
}
