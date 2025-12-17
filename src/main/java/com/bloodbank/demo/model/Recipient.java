package com.bloodbank.demo.model;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;

@Entity
public class Recipient {
	@Id
	@GeneratedValue(strategy=GenerationType.AUTO)
	private long recipientID;
	private String name;
	private String age;
	private String gender;
	private String weight;
	private String bloodGroup;
	private String dob;
	private String address;
	private String phoneno;
	private String patientnumber;
	private String yearsofTreatment ;
	private String locationofbeingTreated;
	private String pincode ;
	private String state;
	private String email;
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getAge() {
		return age;
	}
	public void setAge(String age) {
		this.age = age;
	}
	public String getGender() {
		return gender;
	}
	public void setGender(String gender) {
		this.gender = gender;
	}
	public String getWeight() {
		return weight;
	}
	public void setWeight(String weight) {
		this.weight = weight;
	}
	public String getBloodGroup() {
		return bloodGroup;
	}
	public void setBloodGroup(String bloodGroup) {
		this.bloodGroup = bloodGroup;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public String getPhoneno() {
		return phoneno;
	}
	public void setPhoneno(String phoneno) {
		this.phoneno = phoneno;
	}
	public String getPatientnumber() {
		return patientnumber;
	}
	public void setPatientnumber(String patientnumber) {
		this.patientnumber = patientnumber;
	}
	public String getYearsofTreatment() {
		return yearsofTreatment;
	}
	public void setYearsofTreatment(String yearsofTreatment) {
		this.yearsofTreatment = yearsofTreatment;
	}
	public String getLocationofbeingTreated() {
		return locationofbeingTreated;
	}
	public void setLocationofbeingTreated(String locationofbeingTreated) {
		this.locationofbeingTreated = locationofbeingTreated;
	}
	public Recipient() {
		super();
	}
	public long getRecipientID() {
		return recipientID;
	}
	public void setRecipientID(long recipientID) {
		this.recipientID = recipientID;
	}
	public String getPincode() {
		return pincode;
	}
	public void setPincode(String pincode) {
		this.pincode = pincode;
	}
	public String getState() {
		return state;
	}
	public void setState(String state) {
		this.state = state;
	}
	public Recipient(String pincode, String state) {
		super();
		this.pincode = pincode;
		this.state = state;
	}
	public String getDob() {
		return dob;
	}
	public void setDob(String dob) {
		this.dob = dob;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	
	
	
}
