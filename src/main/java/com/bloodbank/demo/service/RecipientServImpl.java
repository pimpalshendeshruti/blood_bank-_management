 package com.bloodbank.demo.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.bloodbank.demo.model.Recipient;
import com.bloodbank.demo.model.UserAnswers;
import com.bloodbank.demo.repository.RecipientRepository;
import com.bloodbank.demo.repository.UserAnswerRepository;

@Service
public class RecipientServImpl implements RecipientService {

	@Autowired
	private RecipientRepository recipientRepository;
	
	@Autowired
	private UserAnswerRepository answerRepository;
	
	@Override
	public Recipient saveRecipient(Recipient recipient) {
		return recipientRepository.save(recipient);
	}

	@Override
	public UserAnswers saveAns(UserAnswers answers) {
		return answerRepository.save(answers);
	}

	@Override
	public Recipient findByEmail(String email) {
		// TODO Auto-generated method stub
		return recipientRepository.findByEmail(email);
	}

}
