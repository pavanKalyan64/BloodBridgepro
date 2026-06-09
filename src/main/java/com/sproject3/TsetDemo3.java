package com.sproject3;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class TsetDemo3 extends HttpServlet {

	private static final long serialVersionUID = 1L;

	public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		System.out.println("hello");
		String fname = request.getParameter("FirstName");// name from input tag
		String lname = request.getParameter("LastName");// name from input tag
		String pass = request.getParameter("Password");// name from input tag
		response.setContentType("text/html");
		PrintWriter p = response.getWriter();

		if (fname.matches("[a-zA-Z]+") && lname.matches("[a-zA-Z]+")
				&& pass.matches("^[A-Z](?=.*[a-z])(?=.*\\d)(?=.*[@#$%^&+=!]).{7,}$")) {
			p.println("<!DOCTYPE html>\r\n" + "<html lang=\"en\">\r\n" + "<head>\r\n"
					+ "    <meta charset=\"UTF-8\">\r\n" + "    <title>Welcome</title>\r\n" + "\r\n"
					+ "    <!-- Bootstrap CDN -->\r\n"
					+ "    <link href=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css\" rel=\"stylesheet\">\r\n"
					+ "\r\n" + "    <style>\r\n" + "        body {\r\n"
					+ "            background: linear-gradient(135deg, #4facfe, #00f2fe);\r\n"
					+ "            height: 100vh;\r\n" + "            display: flex;\r\n"
					+ "            align-items: center;\r\n" + "            justify-content: center;\r\n"
					+ "        }\r\n" + "\r\n" + "        .card {\r\n" + "            border-radius: 20px;\r\n"
					+ "            box-shadow: 0 10px 30px rgba(0,0,0,0.2);\r\n"
					+ "            animation: fadeIn 1s ease-in-out;\r\n" + "        }\r\n" + "\r\n"
					+ "        h1 {\r\n" + "            font-weight: bold;\r\n" + "            color: #333;\r\n"
					+ "        }\r\n" + "\r\n" + "        .btn-custom {\r\n" + "            border-radius: 25px;\r\n"
					+ "            padding: 10px 25px;\r\n" + "        }\r\n" + "\r\n"
					+ "        @keyframes fadeIn {\r\n"
					+ "            from {opacity: 0; transform: translateY(20px);}\r\n"
					+ "            to {opacity: 1; transform: translateY(0);}\r\n" + "        }\r\n"
					+ "    </style>\r\n" + "</head>\r\n" + "\r\n" + "<body>\r\n" + "\r\n"
					+ "<div class=\"card p-5 text-center\">\r\n"
					+ "    <h1 class=\"mb-3\">🎉 Welcome to Servlet World</h1>\r\n"
					+ "    <p class=\"text-muted mb-4\">Login Successful! Enjoy your journey 🚀</p>\r\n" + "\r\n"
					+ "    <a href=\"#\" class=\"btn btn-primary btn-custom\">Get Started</a>\r\n" + "</div>\r\n"
					+ "\r\n" + "</body>\r\n" + "</html>");
		} else {
			p.println("<html><body><h1> Wrong Credentials !!</h1></body></html>");
		}
	}

}
