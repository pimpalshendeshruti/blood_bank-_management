package com.bloodbank.demo.service;

import com.bloodbank.demo.model.Recipient;
import com.bloodbank.demo.model.UserAnswers;


public interface RecipientService {
	
	Recipient saveRecipient(Recipient recipient);
	
	UserAnswers saveAns(UserAnswers answers);
	
	public Recipient findByEmail(String email);
}
