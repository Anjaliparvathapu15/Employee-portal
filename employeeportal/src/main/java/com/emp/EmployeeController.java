package com.emp;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

@Controller
public class EmployeeController {
	
	@Autowired
	EmployeeDAO dao;
	
	@RequestMapping("/")
	public String home() {
		return "index";
	}
	
	@RequestMapping("/employeeform")
	public String showForm(Model model) {
		model.addAttribute("employee",new Employee());
		return "employeeform";
	}
	
	@RequestMapping(value="/saveEmployee",method=RequestMethod.POST)
	String saveEmployee(@ModelAttribute("employee") Employee emp){
		dao.createEmployee(emp);
		return "redirect:/view";
	}
	
	@RequestMapping(value="/view", method=RequestMethod.GET)
	public String view(Model m) {

	    m.addAttribute("employees", dao.getAllEmployees());

	    return "viewemployees";
	}
	
	@RequestMapping("/edit/{id}")
	public String edit(@PathVariable("id") int id,Model m) {
		m.addAttribute("employee",dao.getEmployeeById(id));
		return "editemployee";
	}
	
	@RequestMapping(value="/edit/update",method=RequestMethod.POST)
	public String update(@ModelAttribute Employee e) {
		System.out.println("message-----"+e);
		dao.updateEmployee(e);
		return "redirect:/view";
	}

	@RequestMapping("/delete/{id}")
	public String delete(@PathVariable("id") int id) {
		dao.deleteEmployee(id);
		return "redirect:/view";
	}

}
