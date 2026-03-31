package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/alog")
public class AdminLoginServlet extends HttpServlet 
{
	public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException
	{
		AdminBean abean=new AdminLoginDao().checkAdminLogin(req.getParameter("aName"), req.getParameter("aPwd"));
		if(abean==null)
		{
			req.getRequestDispatcher("AdminLogin.html").forward(req, res);
		}
		else
		{
			HttpSession session=req.getSession();
			session.setAttribute("AdminBean", abean);
			req.getRequestDispatcher("AdminHome.jsp").forward(req, res);
		}
	}
}
