package com.bloodbank.demo.model;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;

@Entity
public class Donor {
	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private Long donorId;
	private String name;
	private String age;
	private String gender;
	private String weight;
	private String bloodGroup;
	private String dob;
	private String address;
	
	private String phoneno;
	
	private String health_isssues;
	
	private String lastDonation;
	private String state;
	private String pincode;
	private String email;

	public Long getDonorId() {
		return donorId;
	}

	public void setDonorId(Long donorId) {
		this.donorId = donorId;
	}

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

	

	public String getHealth_isssues() {
		return health_isssues;
	}

	public void setHealth_isssues(String health_isssues) {
		this.health_isssues = health_isssues;
	}

	public String getLastDonation() {
		return lastDonation;
	}

	public void setLastDonation(String lastDonation) {
		this.lastDonation = lastDonation;
	}

	

	
	public String getWeight() {
		return weight;
	}

	public void setWeight(String weight) {
		this.weight = weight;
	}

	public Donor(Long donorId, String name, String age, String gender, String weight, String bloodGroup, String address,
			String contact_no, String health_isssues, String lastDonation) {
		super();
		this.donorId = donorId;
		this.name = name;
		this.age = age;
		this.gender = gender;
		this.weight = weight;
		this.bloodGroup = bloodGroup;
		this.address = address;
		
		this.health_isssues = health_isssues;
		this.lastDonation = lastDonation;
	}

	public Donor() {
		super();
	}

	public String getPhoneno() {
		return phoneno;
	}

	public void setPhoneno(String phoneno) {
		this.phoneno = phoneno;
	}

	

	public String getState() {
		return state;
	}

	public void setState(String state) {
		this.state = state;
	}

	public String getPincode() {
		return pincode;
	}

	public void setPincode(String pincode) {
		this.pincode = pincode;
	}

	public Donor(String bloodGroup, String lastdonation, String state, String pincode) {
		super();
		this.bloodGroup = bloodGroup;
		
		this.state = state;
		this.pincode = pincode;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getDob() {
		return dob;
	}

	public void setDob(String dob) {
		this.dob = dob;
	}
	

}
