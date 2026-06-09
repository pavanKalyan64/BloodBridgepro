package com.project2;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

public class TestpProject extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public TestpProject() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String FirstName = request.getParameter("FirstName");
		String LastName = request.getParameter("LastName");
		String Password = request.getParameter("Password");
		
		

		System.out.println(FirstName);
		System.out.println(LastName);
		System.out.println(Password);
		
		

	}

}
