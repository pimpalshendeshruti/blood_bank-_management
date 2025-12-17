package com.bloodbank.demo.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.bloodbank.demo.model.Hospital;

public interface HospitalRepository extends JpaRepository<Hospital, Long> {
 Hospital findByEmail(String emai);
}
