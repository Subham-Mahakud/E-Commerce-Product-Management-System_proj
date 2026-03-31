package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/update2")
public class CustomerUpdateProductServlet extends HttpServlet 
{
	@Override
	public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException
	{
		HttpSession session=req.getSession(false);
		if(session==null)
		{
			req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
		}
		String pCode=req.getParameter("pcode");
		String pQty=req.getParameter("preq");
		double price=Double.parseDouble(req.getParameter("price"));
		String msg=new CustomerUpadateProductDao().upadateQuantity(pCode, pQty);
		if(msg.equals("Order placed successfully!!!"))
		{
			req.setAttribute("msg", msg);
			req.setAttribute("price", price*Integer.parseInt(pQty));
			req.getRequestDispatcher("OrderConfirmed.jsp").forward(req, res);
		}
		else
		{
			req.setAttribute("msg", msg);
			req.getRequestDispatcher("CustomerViewProduct.jsp").forward(req, res);
		}
	}
}
