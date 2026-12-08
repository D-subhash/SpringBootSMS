package com.sms.service;
import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.RequestMapping;
import com.sms.dao.StudentRepository;
import com.sms.model.Student;
@Service
public class StudentService {
	private StudentRepository repository;
	public StudentService(StudentRepository repository) {
		super();
		this.repository = repository;
	}
	public Student saveStudent(Student student) {
		return repository.save(student);
	}
	public Student checkLogin(String email, String password) {
		return repository.findByEmailAndPassword(email, password).orElse(new Student());
	}
	public List<Student> getAllStudents() {
		return repository.findAll();
	}
	public Student searchStudent(String email) {
		return repository.findByEmail(email).orElse(new Student());
	}
	public void deleteStudent(int id) {
		repository.deleteById(id);
		
	}
}
