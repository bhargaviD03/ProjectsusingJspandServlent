package service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Timestamp;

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
}
