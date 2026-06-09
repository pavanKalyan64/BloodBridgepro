package com.project;

import jakarta.servlet.Servlet;
import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import java.io.IOException;


public class TestDemo1 implements Servlet{

   
    public TestDemo1() {
    }

	public void init(ServletConfig config) throws ServletException {
		System.out.println("Hello init");
	}

	
	public void destroy() {
	}

	
	public ServletConfig getServletConfig() {
		return null;
	}

	
	public String getServletInfo() {
		return null; 
	}

	
	public void service(ServletRequest request, ServletResponse response) throws ServletException, IOException {
		System.out.println("Hello Service");
	}

}
