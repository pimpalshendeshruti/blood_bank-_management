
package com.bloodbank.demo.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.bloodbank.demo.model.UserDetails;

public interface UserRepository extends JpaRepository<UserDetails, Long> {
	public Optional<UserDetails> findByEmail(String email);

	public UserDetails findByEmailAndPassword(String email, String password);

	

}

