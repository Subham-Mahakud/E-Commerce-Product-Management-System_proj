package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ulogin")
public class CustomerLoginServlet extends HttpServlet 
{
	@Override
	public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException
	{
		CustomerBean cbean=new CustomerLoginDao().verifyLogin(req.getParameter("uName"), req.getParameter("uPwd"));
		if(cbean==null)
		{
			req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
		}
		HttpSession session=req.getSession();
		session.setAttribute("CustomerBean", cbean);
		req.getRequestDispatcher("CustomerHome.jsp").forward(req, res);
		
	}
}
