package com.bloodbank.demo.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.bloodbank.demo.model.Hospital;
import com.bloodbank.demo.model.UserDetails;
import com.bloodbank.demo.service.Hospitalservice;
import com.bloodbank.demo.service.UserDetailService;
import com.bloodbank.demo.utility.ProjectConstants;

import jakarta.servlet.http.HttpSession;
@Controller
public class HospitalController {
	@Autowired
	private Hospitalservice hospitalservice; 
	
	@Autowired
	private UserDetailService detailService;

	@Autowired
	private HttpSession session;
	@Autowired
	private UserDetailService userDetailService;
	
	@GetMapping("/getHosp")
	private String getHospital() {
		return "hospital_regi1";
		
	}
	
	@GetMapping("/hospital_dash")
	public String hospitalDashboard() {
		return "hospitaldash";
		
	}

	@GetMapping("/hospital_profile")
	public String hospitalprofile(Model model) {
		UserDetails user = (UserDetails) session.getAttribute("user");
		Hospital hospital = hospitalservice.findByEmail(user.getEmail());
		model.addAttribute("hospital", hospital);
		return "hospital_profile";
		
	}
	
	@GetMapping("/hospital_list")
	public String hospitalList(Model model) {
		List<Hospital> hospitalList = hospitalservice.getHospitalList();
		System.out.println(hospitalList);
	model.addAttribute("hospitalList",hospitalList);
		return "donorList";
		
	}
	
	@PostMapping("/addHospital")
	private String savehospital1(Hospital hospital) {
	    UserDetails user = (UserDetails) session.getAttribute("user");

	    hospital.setHospitalId(user.getId());
		return "redirect:/getHosp";
	
	}
	
	@PostMapping("/addHosp")
	private String saveHospital(Hospital hospital) {
		//Hospital hospital= new Hospital();
		//hospitalservice.savehospital(hospital);	

		UserDetails userHospital= new UserDetails();
		userHospital.setName(hospital.getName());
		userHospital.setEmail(hospital.getEmail());
		userHospital.setRoles(ProjectConstants.hospital);
		userHospital.setPassword(hospital.getPassword());
		userDetailService.saveHospital(userHospital);

		hospital.setHospitalId(userHospital.getId());
		hospitalservice.savehospital(hospital);	

		return "redirect:/getHosp";
	}
	
}
