package com.vproject;

import java.io.IOException;
import java.io.PrintWriter;

import com.vdao.TestDaoClass;
import com.vmodel.TestStudent;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

//@WebServlet("/TestServlet")
public class TestServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public TestServlet() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String fname = request.getParameter("fname");// name from input tag
		int marks = Integer.parseInt(request.getParameter("marks"));// name from input tag

		response.setContentType("text/html");
		PrintWriter p = response.getWriter();

		if (fname.matches("[a-zA-Z]+") && marks > 0 && marks <= 100) {

			TestStudent s = new TestStudent();
			s.setSname(fname);
			s.setSmarks(marks);

			TestDaoClass t = new TestDaoClass();

			int id = t.insertStudent(s); 

			if (id > 0) {

			    TestStudent student = t.getStudentById(id); 

			    request.setAttribute("data", student);

			    request.getRequestDispatcher("/data.jsp").forward(request, response);

			} else {

			    RequestDispatcher rd = request.getRequestDispatcher("error.jsp");
			    rd.forward(request, response);
			}
		} else {
			p.println("<html><body><h1> Wrong Credentials !!</h1></body></html>");
		}
 
	}

}
