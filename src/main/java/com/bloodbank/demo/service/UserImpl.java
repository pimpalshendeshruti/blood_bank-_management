package com.bloodbank.demo.service;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.bloodbank.demo.model.UserDetails;
import com.bloodbank.demo.repository.UserRepository;
import com.bloodbank.demo.utility.ProjectConstants;
@Service
public class UserImpl implements UserDetailService {

	@Autowired
	private UserRepository repository;
	
	@Override
	public UserDetails saveRecipient(UserDetails userDetail) {
		userDetail.setRoles(ProjectConstants.receipient);
		return repository.save(userDetail);
		
	}

	@Override
	public UserDetails saveDonor(UserDetails userDetail) {
		userDetail.setRoles(ProjectConstants.donor);
		
		return repository.save(userDetail);
	}

	/*
	 * @Override public String authenticate(String email, String password) {
	 * 
	 * UserDetails user = repository.findByEmail(email);
	 * 
	 * System.out.println(user); if(password.equals(user.getPassword())) { return
	 * user.getRoles(); } else { return "User Not found"; } }
	 */
	@Override
	public UserDetails getBYUserId(Long id) {
		return repository.findById(id).orElseThrow(()-> new RuntimeException("User Not Found"));
	}

	@Override
	public Optional<UserDetails> getByEmail(String email) {
		return repository.findByEmail(email);
	}

	@Override
	public UserDetails saveHospital(UserDetails details) {
		details.setRoles(ProjectConstants.hospital);
		return repository.save(details);
	}

	

	
	
	/*
	 * @Autowired private UserRepository repository;
	 * 
	 * @Override public String saveEmployee(UserDetails userDetail) {
	 * repository.save(userDetail); return "redirect:/register"; }
	 */

	


}