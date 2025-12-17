package com.bloodbank.demo.service;

import com.bloodbank.demo.model.Donor;
import com.bloodbank.demo.model.DonorAnswer;
import com.bloodbank.demo.model.Recipient;

public interface DonorService {
	
	public Donor saveDonor(Donor donor);

	public DonorAnswer saveAnswerDonor(DonorAnswer answer);

	public Donor findByEmail(String email);
	
	//public Recipient findByEmail(String email);

}
