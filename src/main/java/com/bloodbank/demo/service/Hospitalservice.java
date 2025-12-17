package com.bloodbank.demo.service;

import java.util.List;

import com.bloodbank.demo.model.Hospital;

public interface Hospitalservice {

	public Hospital savehospital(Hospital hospital);

	public List<Hospital> getHospitalList();
	
	public Hospital findByEmail(String email);
}
