package com.symplifica.employees_api.service;

import com.symplifica.employees_api.model.Employee;
import java.util.List;

public interface EmployeeService {
    List<Employee> findAll();
    Employee save(Employee employee);
}