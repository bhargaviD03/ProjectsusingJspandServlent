package service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;

import model.AppointmentModel;

public class Patientserver {
	String token ="insert into Appointment(tokenid,patientname,age,phone,"
			+ "healthproblem,timeslot) values(?,?,?,?,?,?)";
	DbConnection data = new DbConnection();
	Connection conn= data.dbConnection();
	public String tokenLogic(AppointmentModel logic) {
		String confirm=null;
		try {
		PreparedStatement ps = conn.prepareStatement(token);
		ps.setInt(1,logic.getTokenid());
		ps.setString(2,logic.getPatientname());
		ps.setByte(3,logic.getAge());
		ps.setLong(4,logic.getPhone());
		ps.setString(5,logic.getHealthproblem());
		ps.setTimestamp(6, Timestamp.valueOf(logic.getTimeslot()));
		int row = ps.executeUpdate();
		if(row==1) {
			System.out.println("Appointment confirmed "+logic.getTimeslot());
			confirm="Appointment of "+logic.getPatientname()+" "+"confirmed at"+" "+logic.getTimeslot();
		}
		}catch(SQLException e){
			System.out.println(e.getMessage());
			 System.out.println("Appointment booking failed");
		}
		return confirm;
	}
	

	String update="update Appointment set patientname=?,age=?,phone=?,"
			+ "healthproblem=?,timeslot=? where tokenId=?";
	
	public String updateDetails(AppointmentModel logic) {
		String Update=null; 
		try {
			PreparedStatement ps = conn.prepareStatement(update);
			ps.setString(1,logic.getPatientname());
			ps.setByte(2,logic.getAge());
			ps.setLong(3,logic.getPhone());
			ps.setString(4,logic.getHealthproblem());
			ps.setTimestamp(5, Timestamp.valueOf(logic.getTimeslot()));
			ps.setInt(6,logic.getTokenid());
			int row = ps.executeUpdate();
			if(row==1) {
				System.out.println("Appointment details of"+" "+ logic.getPatientname()+" "+"is Updated");
				Update = "Appointment details updated successfully!";
	        } else {
	            Update = "No appointment found with Token ID: "
	                    + logic.getTokenid();
	        }
		}
		catch(SQLException e) {
			System.out.println(e.getMessage());
			Update=e.getMessage();
		}
		return Update;
	}
	
	
	String display ="select * from Appointment";
	public ArrayList<AppointmentModel> DisplayAllDetails() {
		ArrayList<AppointmentModel> dashboard = new ArrayList<>();
		try {
			Statement st = conn.createStatement();
			ResultSet rs = st.executeQuery(display);
			while(rs.next()) {
				AppointmentModel datas=new AppointmentModel(); 
				datas.setTokenid(rs.getInt("tokenid"));
				datas.setPatientname(rs.getString("patientname"));
				datas.setAge(rs.getByte("age"));
				datas.setPhone(rs.getLong("phone"));
				datas.setHealthproblem(rs.getString("healthproblem"));
				Timestamp ts = rs.getTimestamp("timeslot");
				if (ts != null) {
	                datas.setTimeslot(ts.toLocalDateTime());
	            }

				dashboard.add(datas);
			}
		}catch(SQLException e) {
			System.out.println(e.getMessage());
		}
		return dashboard;
	}
	
	String Delete = "delete from Appointment where tokenid=?";
	
	public String deletetable(AppointmentModel logic) {
		String res =null;
		try {
			PreparedStatement ps = conn.prepareStatement(Delete);
			ps.setInt(1, logic.getTokenid());
			ps.setString(2, logic.getPatientname());
			ps.setByte(3, logic.getAge());
			ps.setLong(4, logic.getPhone());
			ps.setString(5, logic.getHealthproblem());
			ps.setTimestamp(6,Timestamp.valueOf(logic.getTimeslot()));
			int row =ps.executeUpdate();
			if(row==1) {
				System.out.println("Deleted the data successfully");
				res="Appointment details of"+" "+ logic.getPatientname()+" "+"isDeleted";
			}else {
				System.out.println("Data is not found");
				res="Data is not found";
			}
		}catch(SQLException e) {
			System.out.println(e.getMessage());
			res=e.getMessage();
		}
		return res;
	}
}