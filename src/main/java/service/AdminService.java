package service;

import java.sql.Connection; 
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;

import model.Adminmodel;

public class AdminService {
	String insert = "insert into Hospital (StaffId,StaffName,StaffDesignation,StaffPassword)"
			+"value (?,?,?,?)";
	
	DbConnection data = new DbConnection();
	Connection conn= data.dbConnection();
	
	public String insertTable(Adminmodel admin) {
		 String Result=null;
		try {
			PreparedStatement ps = conn.prepareStatement(insert);
			ps.setInt(1,admin.getId());
			ps.setString(2,admin.getName());
			ps.setString(3,admin.getDesignation());
			ps.setString(4,admin.getPassword());
			int row = ps.executeUpdate();
			if(row==1) {
				System.out.println("Admin Registration is Successfull");
				Result="Staff Registration is Successfull";
			}
		} catch (SQLException e) {
			System.out.println(e.getMessage());
			Result=e.getMessage();		
			}
		return Result ;
	}
	
	
	String select="select * from Hospital where StaffId=? and StaffPassword=? ";
	
	public String LoginLogic(Adminmodel admin) {
		String output=null;
		try {
			PreparedStatement ps = conn.prepareStatement(select);
			ps.setInt(1,admin.getId());
			ps.setString(2,admin.getPassword());
			ResultSet rs = ps.executeQuery();
			if(rs.next()) {
				output="Login Successful";
			}else {
				output="Login Failed";
			}
		} catch (SQLException e) {
			System.out.println(e.getMessage());
			output=e.getMessage();
		}
		return output;
	}
	
}
