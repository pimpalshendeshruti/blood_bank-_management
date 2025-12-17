package com.bloodbank.demo.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.bloodbank.demo.model.Donor;

public interface DonorRepository  extends JpaRepository<Donor, Long>{

	public Donor findByEmail(String email);
}
