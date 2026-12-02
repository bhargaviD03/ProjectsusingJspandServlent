package model;

public class Adminmodel {
	// we need to write model code Java Bean or POJO class method
	private int StaffId;
	private String StaffName; 
	private String StaffDesignation; 
	private String StaffPassword; 
	
	public Adminmodel(int id,String StaffName,String StaffDesignation,String StaffPassword) {
		this.StaffId = id;
		this.StaffName = StaffName;
		this.StaffDesignation = StaffDesignation;
		this.StaffPassword = StaffPassword;
	}
	
	public Adminmodel() {

	}
	
	public void setId(int StaffId) {
		this.StaffId = StaffId;
	}
	
	public void setName(String StaffName) {
		this.StaffName = StaffName;
	}
	
	public void setDesignation(String StaffDesignation) {
		this.StaffDesignation = StaffDesignation;
	}
	
	public void setPassword(String StaffPassword) {
		this.StaffPassword = StaffPassword;
	}
	
	public int getId() {
		return StaffId;
	}
	
	public String getName() {
		return StaffName;
	}
	
	public String getDesignation() {
		return StaffDesignation;
	}
	
	public String getPassword() {
		return StaffPassword;
	}
	

}
