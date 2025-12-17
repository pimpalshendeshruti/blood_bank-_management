package com.bloodbank.demo.controller;

import org.apache.catalina.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;

import com.bloodbank.demo.model.Recipient;
import com.bloodbank.demo.model.UserAnswers;
import com.bloodbank.demo.model.UserDetails;
import com.bloodbank.demo.service.RecipientService;

import jakarta.servlet.http.HttpSession;

@Controller
public class RecipientController {

	@Autowired
	private RecipientService recipientService;
	
	@Autowired
	private HttpSession session;
	@PostMapping("/saveRecipient")
	public String saveRecipient(Recipient recipient, HttpSession session) {
	    UserDetails user = (UserDetails) session.getAttribute("user");
	    if (user == null) {
	        return "redirect:/patient-regi";
	    }
	    System.out.println("working");
	    
	    Recipient existingRecipient = recipientService.findByEmail(user.getEmail());
	   System.out.println(existingRecipient);
	    if (existingRecipient != null) {
	        existingRecipient.setGender(recipient.getGender());
	        existingRecipient.setLocationofbeingTreated(recipient.getLocationofbeingTreated());
	        existingRecipient.setAddress(recipient.getAddress());
	        existingRecipient.setPhoneno(recipient.getPhoneno());
	        existingRecipient.setBloodGroup(recipient.getBloodGroup());
	        existingRecipient.setDob(recipient.getDob());
	        existingRecipient.setYearsofTreatment(recipient.getYearsofTreatment());
	        existingRecipient.setAge(recipient.getAge());
	        existingRecipient.setPatientnumber(recipient.getPatientnumber());
	        existingRecipient.setPincode(recipient.getPincode());
	        existingRecipient.setWeight(recipient.getWeight());
	        existingRecipient.setState(recipient.getState());
	        recipientService.saveRecipient(existingRecipient);
	    }
	    
	    return "redirect:/patient-regi";
	}

	@PostMapping("/saveUserAnswer")
    public String saveUserAnswer( UserAnswers userAnswer) {
		System.out.println("workingggg");
		UserDetails user = (UserDetails) session.getAttribute("user");
		userAnswer.setRecipientId(user.getId());
		recipientService.saveAns(userAnswer);
        return "redirect:/compatibility";
    }
}
