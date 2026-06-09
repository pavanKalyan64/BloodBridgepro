package com.vmodel;

public class TestStudent {

	private int sno;
	private String sname;
	private int smarks;

//	@Override
//	public String toString() {
//		return "TestStudent [sno=" + sno + ", sname=" + sname + ", smarks=" + smarks + "]";
//	}

	public int getSno() {
		return sno;
	}

	public void setSno(int sno) {
		this.sno = sno;
	}

	public String getSname() {
		return sname;
	}

	public void setSname(String sname) {
		this.sname = sname;
	}

	public int getSmarks() {
		return smarks;
	}

	public void setSmarks(int smarks) {
		this.smarks = smarks;
	}

	public TestStudent() {

	}

	public TestStudent(int sn, String sna, int sm) {
		this.sno = sn;
		this.sname = sna;
		this.smarks = sm;
	}

	public static void main(String[] args) {

	}

}
