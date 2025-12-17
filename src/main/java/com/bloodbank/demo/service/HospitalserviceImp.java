package com.bloodbank.demo.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.bloodbank.demo.model.Hospital;
import com.bloodbank.demo.repository.HospitalRepository;

@Service
public class HospitalserviceImp  implements Hospitalservice{
@Autowired
	private HospitalRepository hospitalRepository;

	@Override
	public Hospital savehospital(Hospital hospital) {
		return hospitalRepository.save(hospital);
	}

	@Override
	public List<Hospital> getHospitalList() {
		return hospitalRepository.findAll();
	}

	@Override
	public Hospital findByEmail(String email) {
		// TODO Auto-generated method stub
		return hospitalRepository.findByEmail(email);
	}
}
