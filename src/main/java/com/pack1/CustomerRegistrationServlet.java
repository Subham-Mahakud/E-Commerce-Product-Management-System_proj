package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/uregister")
public class CustomerRegistrationServlet extends HttpServlet
{
	@Override
	public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException
	{
		CustomerBean cbean=new CustomerBean();
		
		cbean.setCustomerName(req.getParameter("uName"));
		cbean.setPassword(req.getParameter("uPwd"));
		cbean.setFirstName(req.getParameter("fName"));
		cbean.setLastname(req.getParameter("lName"));
		cbean.setAddress(req.getParameter("address"));
		cbean.setMail(req.getParameter("mail"));
		cbean.setPhone(req.getParameter("phone"));
		
		int rowCount=new CustomerRegisterDao().registerUser(cbean);
		if(rowCount>0)
		{
			req.setAttribute("msg", "Regstration successfull");
			req.getRequestDispatcher("CustomerRegistration.jsp").forward(req, res);
		}
		else
		{
			req.setAttribute("msg", "Registration un-successfull, try again!!!");
			req.getRequestDispatcher("CustomerRegistration.jsp").forward(req, res);
		}
	}
}
