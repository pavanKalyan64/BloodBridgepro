package com.utility;

import java.sql.Connection;
import java.sql.DriverManager;

public class DbConnection {
	Connection con = null;

	public  Connection getConnection() {
		try {
			// Loading
			Class.forName("com.mysql.cj.jdbc.Driver");

			// Connection
			con = DriverManager.getConnection("jdbc:mysql://localhost:3306/jdbc", "root", "root");
		} catch (Exception e) {
			System.out.println(e.getMessage());
		}
		return con;
	}

}
