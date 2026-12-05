package model;

import java.time.LocalDateTime;
//LocalDateTime.of(2026, 12, 4, 10, 30);
public class AppointmentModel {
	private int tokenid ; 
	private String patientname;
	private byte age ;
	private long phone;
	private String healthproblem;
	private LocalDateTime timeslot;
	
	public AppointmentModel(int tokenid, String patientname, byte age, long phone, String healthproblem,
			LocalDateTime timeslot) {
		super();
		this.tokenid = tokenid;
		this.patientname = patientname;
		this.age = age;
		this.phone = phone;
		this.healthproblem = healthproblem;
		this.timeslot = timeslot;
	}
	
	public AppointmentModel() {
		
	}
	public int getTokenid() {
		return tokenid;
	}
	public void setTokenid(int tokenid) {
		this.tokenid = tokenid;
	}
	public String getPatientname() {
		return patientname;
	}
	public void setPatientname(String patientname) {
		this.patientname = patientname;
	}
	public byte getAge() {
		return age;
	}
	public void setAge(byte age) {
		this.age = age;
	}
	public long getPhone() {
		return phone;
	}
	public void setPhone(long phone) {
		this.phone = phone;
	}
	public String getHealthproblem() {
		return healthproblem;
	}
	public void setHealthproblem(String healthproblem) {
		this.healthproblem = healthproblem;
	}
	public LocalDateTime getTimeslot() {
		return timeslot;
	}
	public void setTimeslot(LocalDateTime timeslot) {
		this.timeslot = timeslot;
	}

	
}
