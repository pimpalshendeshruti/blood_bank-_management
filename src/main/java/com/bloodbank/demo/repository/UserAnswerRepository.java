package com.bloodbank.demo.repository;


import org.springframework.data.jpa.repository.JpaRepository;

import com.bloodbank.demo.model.UserAnswers;

public interface UserAnswerRepository extends JpaRepository<UserAnswers, Long> {

}
