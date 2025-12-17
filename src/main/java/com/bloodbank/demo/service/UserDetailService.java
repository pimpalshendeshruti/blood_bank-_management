package com.bloodbank.demo.service;

import java.util.Optional;

import org.springframework.ui.Model;

import com.bloodbank.demo.model.UserDetails;

public interface UserDetailService {

	//public String saveEmployee(UserDetails userDetail);

public	UserDetails saveDonor(UserDetails userDetail) ;
	
public	UserDetails saveRecipient(UserDetails userDetail) ;


public UserDetails saveHospital(UserDetails details);


//public String authenticate(String email,String password);

public UserDetails getBYUserId(Long id);

public Optional<UserDetails> getByEmail(String email);

}
