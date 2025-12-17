package com.bloodbank.demo.model;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;

@Entity
public class Hospital {

	@Id
	private Long hospitalId;
	
	private String name;
	private String license_no;
	private String street;
	private String city;
	private String pincode;
	private String state;
	private String country;
	private String password;
	private String hospitalno;
	
	
	
	
	private Long helpLineNo;
	
	private String roles;
	
	
	
	
	private String email;
	public Long getHospitalId() {
		return hospitalId;
	}


	public void setHospitalId(Long hospitalId) {
		this.hospitalId = hospitalId;
	}


	public String getName() {
		return name;
	}


	public void setName(String name) {
		this.name = name;
	}


	


	public Long getHelpLineNo() {
		return helpLineNo;
	}


	public void setHelpLineNo(Long helpLineNo) {
		this.helpLineNo = helpLineNo;
	}


	public String getRoles() {
		return roles;
	}


	public void setRoles(String roles) {
		this.roles = roles;
	}




	public Hospital(Long hospitalId, String name, String email, Long helpLineNo, String roles,
			Long noOfThalassemicPatient) {
		super();
		this.hospitalId = hospitalId;
		this.name = name;
		
		this.helpLineNo = helpLineNo;
		this.roles = roles;
		
	}


	public Hospital() {
		// TODO Auto-generated constructor stub
	}


	

	public String getLicense_no() {
		return license_no;
	}


	public void setLicense_no(String license_no) {
		this.license_no = license_no;
	}


	public String getStreet() {
		return street;
	}


	public void setStreet(String street) {
		this.street = street;
	}


	public String getCity() {
		return city;
	}


	public void setCity(String city) {
		this.city = city;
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


	public String getCountry() {
		return country;
	}


	public void setCountry(String country) {
		this.country = country;
	}


	public String getPassword() {
		return password;
	}


	public void setPassword(String password) {
		this.password = password;
	}


	public String getHospitalno() {
		return hospitalno;
	}


	public void setHospitalno(String hospitalno) {
		this.hospitalno = hospitalno;
	}


	


	public String getEmail() {
		return email;
	}


	public void setEmail(String email) {
		this.email = email;
	}


	public Hospital(Long hospitalId, String name, String license_no, String street, String city, String pincode,
			String state, String country, String password, String hospitalno, Long helpLineNo, String roles,
			String email) {
		super();
		this.hospitalId = hospitalId;
		this.name = name;
		this.license_no = license_no;
		this.street = street;
		this.city = city;
		this.pincode = pincode;
		this.state = state;
		this.country = country;
		this.password = password;
		this.hospitalno = hospitalno;
		this.helpLineNo = helpLineNo;
		this.roles = roles;
		this.email = email;
	}


	@Override
	public String toString() {
		return "Hospital [hospitalId=" + hospitalId + ", name=" + name + ", license_no=" + license_no + ", street="
				+ street + ", city=" + city + ", pincode=" + pincode + ", state=" + state + ", country=" + country
				+ ", password=" + password + ", hospitalno=" + hospitalno + ", helpLineNo=" + helpLineNo + ", roles="
				+ roles + ", email=" + email + "]";
	}
	
	
	
	
}
