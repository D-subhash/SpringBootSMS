package com.sms.dao;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.sms.model.Student;
@Repository
public interface StudentRepository extends JpaRepository<Student, Integer> {
	public Optional<Student> findByEmailAndPassword(String email, String password);
	
	public Optional<Student> findByEmail(String email);
}
