package com.bloodbank.demo.model;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;

@Entity
public class UserAnswers {

	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private Long answerId;
    private String bloodGroup;
    private String gender;
    private String location;
    private String firstTimeDonor;
    private String lastIllness;
    
    private Long recipientId;

	public Long getAnswerId() {
		return answerId;
	}

	public void setAnswerId(Long answerId) {
		this.answerId = answerId;
	}

	public String getBloodGroup() {
		return bloodGroup;
	}

	public void setBloodGroup(String bloodGroup) {
		this.bloodGroup = bloodGroup;
	}

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}

	public String getLocation() {
		return location;
	}

	public void setLocation(String location) {
		this.location = location;
	}

	public String getFirstTimeDonor() {
		return firstTimeDonor;
	}

	public void setFirstTimeDonor(String firstTimeDonor) {
		this.firstTimeDonor = firstTimeDonor;
	}

	public String getLastIllness() {
		return lastIllness;
	}

	public void setLastIllness(String lastIllness) {
		this.lastIllness = lastIllness;
	}

	public Long getRecipientId() {
		return recipientId;
	}

	public void setRecipientId(Long recipientId) {
		this.recipientId = recipientId;
	}
}
