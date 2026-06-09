package com.vdao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.utility.DbConnection;
import com.vmodel.TestStudent;

public class TestDaoClass implements DaoInterface {

	String status = "Fail";

	public TestStudent getStudentById(int id) {

	    TestStudent s = null;

	    try {
	        DbConnection db = new DbConnection();
	        Connection con = db.getConnection();

	        PreparedStatement ps = con.prepareStatement(
	            "SELECT * FROM testservlet WHERE sno=?"
	        );

	        ps.setInt(1, id);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            s = new TestStudent();
	            s.setSno(rs.getInt("sno"));
	            s.setSname(rs.getString("sname"));
	            s.setSmarks(rs.getInt("smarks"));
	        }

	    } catch (Exception e) {
	        System.out.println(e.getMessage());
	    }

	    return s;
	}

	@Override
	public int insertStudent(TestStudent s) {

	    int id = 0;

	    try {
	        DbConnection db = new DbConnection();
	        Connection con = db.getConnection();

	        PreparedStatement ps = con.prepareStatement(
	            "insert into testservlet(sname,smarks) values(?,?)",
	            PreparedStatement.RETURN_GENERATED_KEYS
	        );

	        ps.setString(1, s.getSname());
	        ps.setInt(2, s.getSmarks());

	        int n = ps.executeUpdate();

	        if (n > 0) {

	            ResultSet rs = ps.getGeneratedKeys();

	            if (rs.next()) {
	                id = rs.getInt(1);
	            }
	        }

	    } catch (Exception e) {
	        System.out.println(e.getMessage());
	    }

	    return id;
	}
}
