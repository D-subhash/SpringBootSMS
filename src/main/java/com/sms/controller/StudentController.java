package com.sms.controller;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.sms.model.Student;
import com.sms.model.Student;
import com.sms.service.StudentService;

import jakarta.servlet.http.HttpSession;
@Controller
public class StudentController {
	private StudentService service;
	public StudentController(StudentService service) {
		super();
		this.service = service;
	}
	@RequestMapping("/save")
	public ModelAndView saveStudent(@ModelAttribute Student student) {
		Student obj = service.saveStudent(student);
		ModelAndView mv = new ModelAndView("register.jsp");
		if(obj != null) {
			mv.addObject("status", "Student Registered Successfully....");
		}else {
			mv.addObject("status", "Error in registering the student...");
		}
		return mv;
	
	}
	@RequestMapping("/login")
	public ModelAndView checkLogin(@RequestParam String email, @RequestParam String password, HttpSession session) {
		ModelAndView mv;
		if(email.equals("admin@codegnan.com") & password.equals("admin@18")) {
			mv = new ModelAndView("admin.jsp");
			session.setAttribute("email", email);
		}else {
			Student obj = service.checkLogin(email, password);
			if(obj.getId() != 0) {
				mv = new ModelAndView("student.jsp");
				session.setAttribute("email",email);
			}else {
				mv = new ModelAndView("login.jsp");
				mv.addObject("status", "Invalid Credentials....");
			}
		}
		return mv;
	}
	@RequestMapping("/findAll")
	public ModelAndView getAllStudents() {
		List<Student> stuList = service.getAllStudents();
		ModelAndView mv = new ModelAndView("viewstus.jsp");
		mv.addObject("stuList", stuList);
		return mv;
	}
	@RequestMapping("/findByEmail")
	public ModelAndView searchStudent(@RequestParam String email) {
		Student student = service.searchStudent(email);
		ModelAndView mv;
		if(student.getId() != 0) {
			mv = new ModelAndView("viewstu.jsp");
			mv.addObject("student", student);
		}else {
			mv = new ModelAndView("search.jsp");
			mv.addObject("status", "Invalid Email...");
		}
		return mv;
	}
	@RequestMapping("/edituser")
	public ModelAndView updateStudent(@ModelAttribute Student student) {
		Student obj = service.searchStudent(student.getEmail());
		student.setPassword(obj.getPassword());
		service.saveStudent(student);
		ModelAndView mv = new ModelAndView("findAll");
		return mv;
	}
	@RequestMapping("/logout")
	public ModelAndView logout(HttpSession session) {
		session.invalidate();
		ModelAndView mv = new ModelAndView("index.jsp");
		return mv;
	}
	@RequestMapping("/viewprofile")
	public ModelAndView viewProfile(HttpSession session) {
		String email = (String)session.getAttribute("email");
		Student student = service.searchStudent(email);
		ModelAndView mv = new ModelAndView("viewprofile.jsp");
		mv.addObject("student", student);
		return mv;
	}
	@RequestMapping("/delete")
	public ModelAndView deleteEmployee(@RequestParam int id) {
		service.deleteStudent(id);
		ModelAndView mv = new ModelAndView("findAll");
		return mv;
	}
}
