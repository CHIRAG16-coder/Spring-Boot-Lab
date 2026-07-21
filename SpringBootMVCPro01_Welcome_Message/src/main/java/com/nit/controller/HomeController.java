package com.nit.controller;

import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class HomeController 
{
	@RequestMapping("/")
	public String getMessage() {
		return "index";
	}
	
	@RequestMapping("/message")
	public String getStudent(Map<String, Object> map) {
		map.put("name", "Chirag");
		return "welcome";
	}
	
	@RequestMapping("/details")
	public String getDetails(Map<String, Object> map) {
		map.put("attr1", new Student("Chirag", 30000.0, "Full Stack Java Placement"));
		map.put("attr2", new Student("Roshan", 25000.0, "Full Stack Python Placement"));
		return "emp";
	}
}
