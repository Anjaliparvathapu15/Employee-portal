package com.emp;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

public class RowMapperImpl implements RowMapper<Employee>{
//manually no need to write the resultset.get method repeatedly
	@Override
	public Employee mapRow(ResultSet rs, int rowNum) throws SQLException {
		Employee emp=new Employee();
		emp.setEid(rs.getInt(1));
		emp.setName(rs.getString(2));
		emp.setAge(rs.getInt(3));
		emp.setSalary(rs.getDouble(4));
		emp.setPhone(rs.getLong(5));
		emp.setCity(rs.getString(6));
		return emp;
	}

}
