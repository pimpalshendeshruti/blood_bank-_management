package com.bloodbank.demo.controller;


import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;

import com.bloodbank.demo.model.Donor;
import com.bloodbank.demo.model.Recipient;
import com.bloodbank.demo.model.UserDetails;
import com.bloodbank.demo.repository.UserRepository;
import com.bloodbank.demo.service.DonorService;
import com.bloodbank.demo.service.RecipientService;
import com.bloodbank.demo.service.UserDetailService;
import com.bloodbank.demo.utility.ProjectConstants;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@Controller
public class UserController {
	
	@Autowired
	private HttpSession session;

	@Autowired
	private UserDetailService detailService;
	
	@Autowired
	private UserRepository repository;
	@Autowired
	private RecipientService recipientService;
	@Autowired
	private DonorService donorService;
	
	@GetMapping("/get")
	public String get() {
		return "welcome";
		
	}
	@GetMapping("/recipient_dash")
	public String getReCipientDash() {
		return "recipient_dashboard";
		
	}
	
	@GetMapping("/getEligibility")
	public String getEligibity() {
		return "eligibility";
		
	}
	@GetMapping("/getrewards")
	public String getrewards() {
		return "rewards";
	}
	@GetMapping("/gethelp")
	public String getHelp() {
		return "help";
	}
	@GetMapping("/getaboutus")
	public String getAboutus() {
		return "aboutus";
	}
	@GetMapping("/getaboutthalassemia")
	public String getthalassemia() {
		return "about_thalassemia";
	}
		
		
	@GetMapping("/donor_regi")
	public String donorReg(Model model) {
		
		UserDetails user = (UserDetails) session.getAttribute("user");
		Donor donor = donorService.findByEmail(user.getEmail());
		model.addAttribute("donor", donor);
		return "donor_regi";
		
	}
	
	@GetMapping("/patient-regi")
	public String patientReg(Model model) {
		
		UserDetails user = (UserDetails) session.getAttribute("user");
		
		Recipient recipient = recipientService.findByEmail(user.getEmail());
		model.addAttribute("recipient",recipient);
		return "recipient-reg2";
		
	}
	
	@GetMapping("/")
	public String home() {
		return "home";
	}
	
	@GetMapping("/register")
	public String getRegister() {
		return "register";
		
	}
	@GetMapping("/recipient_reg")
	public String getRecipient() {
		return "recipient_reg1";
		
	}
	@GetMapping("/compatibility")
	public String getcompatibility() {
		return "compatibility";
		
	}
	

@GetMapping("/video")
public String getvideo() {
	return "video";
	
}
	
	
	@PostMapping("/registerDonor")
	public String register(@ModelAttribute UserDetails details, HttpSession session) {  
	    Optional<UserDetails> email = repository.findByEmail(details.getEmail());
	    System.out.println(email);
	    Donor donor = new Donor();
	    if(email.isPresent()) {
	        // User with the provided email already exists
	        System.out.println("User already present");
	        session.setAttribute("message", "User with this email already exists.");
	        return "redirect:/donor_regi";
	    } else {
	        // User doesn't exist, proceed with registration
	        detailService.saveDonor(details);
	        donor.setEmail(details.getEmail());
	        donorService.saveDonor(donor);
	        session.setAttribute("message", "Registration successful!");
	        return "redirect:/donor_regi"; // Redirect to the home page or any other appropriate page
	    }
	}
	
	
	@PostMapping("/registerRecipient")
public String registerRecipient(@ModelAttribute UserDetails details) {		
	Optional<UserDetails> email = repository.findByEmail(details.getEmail());
		System.out.println(email.toString());
		System.out.println("1122222222222222222222222222");
		Recipient recipient= new Recipient();
		if(email.isPresent()) {
System.out.println("User alreday present");
			
			return "redirect:/patient-regi";

		}
		else {
			
			details.setRoles(ProjectConstants.receipient);
			 detailService.saveRecipient(details);
			 recipient.setEmail(details.getEmail());
			 recipientService.saveRecipient(recipient);
				return "redirect:/recipient_reg";
		}
		
	}

	
	
	@PostMapping("/login")
	public String login(@RequestParam String email, @RequestParam String password, @ModelAttribute UserDetails details, Model model, HttpSession session) {
	    Optional<UserDetails> optionalUser = detailService.getByEmail(email);
	    if (optionalUser.isPresent()) {
	        UserDetails user = optionalUser.get();
	        
	        // Check if the password is correct
	        if (password.equals(user.getPassword())) {
	            // Convert the role String to an integer
	            try {
	                int userRole = Integer.parseInt(user.getRoles());
	                
	                // Set UserDetails object in session
	                session.setAttribute("user", user);
	                
	                // Redirect based on user role
	                if (userRole == 1) {
	                    return "redirect:/donor_dashboard";
	                } else if (userRole == 2) {
	                    return "redirect:/recipient_dash";
	                }else if(userRole==3) {
	                	return "redirect:/hospital_dash";
	                }
	            } catch (NumberFormatException e) {
	                // Handle the case where the role is not a valid integer
	                // Log or throw an exception, or handle it according to your needs
	            }
	        }
	    }
	    // Redirect to login page if authentication fails
	    return "redirect:/get";
	}
	@GetMapping(value = "/logout")
	public String logout_user(HttpSession session, Model model, HttpServletResponse response) {
	    session.removeAttribute("user");
	    session.invalidate();
	    model.addAttribute("message", "Oops! your session has expired. Please login again.");
	    
	    // Add cache control headers to prevent caching
	    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
	    response.setHeader("Pragma", "no-cache"); // HTTP 1.0
	    response.setHeader("Expires", "0"); // Proxies
	    return "welcome";
	}
	

}


	 
	


