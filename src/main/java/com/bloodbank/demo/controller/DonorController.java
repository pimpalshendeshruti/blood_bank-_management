package com.bloodbank.demo.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.bloodbank.demo.model.Donor;
import com.bloodbank.demo.model.DonorAnswer;
import com.bloodbank.demo.model.UserDetails;
import com.bloodbank.demo.service.DonorService;
import com.bloodbank.demo.service.UserDetailService;

import jakarta.servlet.http.HttpSession;

@Controller
public class DonorController {
	@Autowired
	private UserDetailService userDetailService;
	@Autowired
	private DonorService donorService;
	
	@Autowired
	private HttpSession httpSession;
	
	@PostMapping("/saveDonor")
	public String saveDonor(Donor donor, HttpSession httpSession) {
	    UserDetails user = (UserDetails) httpSession.getAttribute("user");
	    
	    System.out.println("working");
	   // UserDetails userId = userDetailService.getBYUserId(user.getId());
	    Donor donor1 = donorService.findByEmail(user.getEmail());
	   // System.out.println(userId.getId());
	    //donor1.setDonorId(userId.getId());
	    
	    donor1.setName(donor.getName());
	    // Setting other attributes of the donor
	    donor1.setAge(donor.getAge());
	    donor1.setGender(donor.getGender());
	    donor1.setWeight(donor.getWeight());
	    donor1.setBloodGroup(donor.getBloodGroup());
	    donor1.setAddress(donor.getAddress());
	    donor1.setPhoneno(donor.getPhoneno());
	    donor1.setHealth_isssues(donor.getHealth_isssues());
	    donor1.setLastDonation(donor.getLastDonation());
	    donor1.setState(donor.getState());
	    donor1.setPincode(donor.getPincode());
	    donor1.setEmail(donor.getEmail());
	    donor1.setDob(donor.getDob());
	    
	    donorService.saveDonor(donor1);

	    return "redirect:/donor_regi"; // Assuming "donor_regi" is a success page or a page to display after saving the donor
	}


	@GetMapping("/donor_dashboard")
	public String getDashBoard() {
		return "donor_dashboard";
		
	}
	
	@GetMapping("/donor_compatability")
	public String donorCompatibility() {
		return "donor_compatability";
		
	}
	
	@PostMapping("/saveDonorAns")
	public String saveDonorAnswer(DonorAnswer answer) {
		
	    UserDetails user = (UserDetails) httpSession.getAttribute("user");
	    answer.setDonorId(user.getId());
		 donorService.saveAnswerDonor(answer);
		return "redirect:/donor_dashboard";
		
	}
	

}
