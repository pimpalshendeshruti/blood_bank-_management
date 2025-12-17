package com.bloodbank.demo.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.bloodbank.demo.model.Donor;
import com.bloodbank.demo.model.DonorAnswer;
import com.bloodbank.demo.model.Recipient;
import com.bloodbank.demo.repository.DonorAnserepository;
import com.bloodbank.demo.repository.DonorRepository;

@Service
public class DonorServiceImpl implements DonorService {
	
	@Autowired
	private DonorRepository donorRepository;
	
	@Autowired
	private DonorAnserepository donorAnserepository;

	@Override
	public Donor saveDonor(Donor donor) {
		
		return donorRepository.save(donor);
	}



	@Override
	public DonorAnswer saveAnswerDonor(DonorAnswer answer) {
		
		
		return donorAnserepository.save(answer);
	}



	@Override
	public Donor findByEmail(String email) {
		// TODO Auto-generated method stub
		return donorRepository.findByEmail(email);
	}



	
	

	
}
