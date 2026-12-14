package com.emp;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class EmployeeDAO {
	@Autowired
	private JdbcTemplate jdbcTemplate;

//public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
//	this.jdbcTemplate = jdbcTemplate;
//}
//Create the data-->insertion
//i row inserted so return int
	int createEmployee(Employee emp) {
		String sql = "Insert into Employee(NAME,AGE,SALARY,PHONE,CITY)VALUES(?,?,?,?,?)";
		return jdbcTemplate.update(sql, emp.getName(), emp.getAge(), emp.getSalary(), emp.getPhone(), emp.getCity());

	}

//Retrieve the data
	List<Employee> getAllEmployees() {
		List<Employee> empList = new ArrayList<Employee>();// []
		String sql = "Select * from employee";
		empList = jdbcTemplate.query(sql, new RowMapperImpl());
		return empList;
	}

	public Employee getEmployeeById(int id) {
		String sql = "select * from employee where eid=?";
		return jdbcTemplate.queryForObject(sql, new Object[] { id }, new RowMapperImpl());
	}

	public int deleteEmployee(int id) {
		String sql = "delete from employee where eid=?";
		return jdbcTemplate.update(sql, id);
	}

	public int updateEmployee(Employee e) {
		String sql = "update employee set name=?,age=?,salary=?,phone=?,city=? where eid=?";
		return jdbcTemplate.update(sql, e.getName(), e.getAge(), e.getSalary(), e.getPhone(), e.getCity(),e.getEid());
	}
}
