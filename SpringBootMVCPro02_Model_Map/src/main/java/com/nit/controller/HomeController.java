package com.nit.controller;

import java.util.HashMap;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

//
@Controller
public class HomeController 
{
	@RequestMapping("/stud")
	public String getStudentDetails(Model model) {
		IO.println("Model Class ::"+model.getClass());
		model.addAttribute("name","Rahul");
		model.addAttribute("course","Java Full Stack");
		model.addAttribute("city","Hyderabad");
		return "details";
	}
	
	@RequestMapping("/emp")
	public String getEmployeeDetails(Model model) {
		model.addAttribute("id",101);
		model.addAttribute("name","Amit");
		model.addAttribute("department","IT");
		model.addAttribute("salary",65000);
		return "employee";
	}
	
	@RequestMapping("/prod")
	public String getProduct(Model model) {
		Map<String,Object> map=new HashMap<>();
		map.put("id",1001);
		map.put("name","Laptop");
		map.put("brand","Dell");
		map.put("price",65000);
		model.addAllAttributes(map);
		return "product";
	}
}
