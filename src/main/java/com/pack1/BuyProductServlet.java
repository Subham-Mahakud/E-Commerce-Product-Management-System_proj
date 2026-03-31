package com.pack1;

import java.io.IOException;
import java.rmi.ServerException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/buy")
public class BuyProductServlet extends HttpServlet {
	public void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException
	{
		HttpSession session=req.getSession(false);
		if(session==null)
		{
			req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
		}
		else
		{
			String pcode=req.getParameter("pcode");
			List<ProductBean> listOfProduct=(ArrayList<ProductBean>)session.getAttribute("Products");
			Iterator<ProductBean> itr=listOfProduct.iterator();
			ProductBean pbean=null;
			while(itr.hasNext())
			{
				pbean=itr.next();
				if(pbean.getProductCode().equals(pcode))
				{
					break;
				}
			}
			req.setAttribute("product", pbean);
			req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
		}
	}
}
