package com.bloodbank.demo.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.bloodbank.demo.model.Recipient;

public interface RecipientRepository extends  JpaRepository<Recipient, Long>{

	
	Recipient findByEmail(String email);
}
