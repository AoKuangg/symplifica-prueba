package com.symplifica.employees_api;

import com.symplifica.employees_api.controller.EmployeeController;
import com.symplifica.employees_api.model.Employee;
import com.symplifica.employees_api.service.EmployeeService;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class EmployeeControllerTest {

    @Mock
    private EmployeeService employeeService;

    @InjectMocks
    private EmployeeController employeeController;

    @Test
    void getAll_retornaListaDeEmpleados() {
        List<Employee> mock = List.of(
            new Employee(1L, "Camilo", "Dev", 3000.0, "Bucaramanga")
        );
        when(employeeService.findAll()).thenReturn(mock);

        ResponseEntity<List<Employee>> response = employeeController.getAll();

        assertEquals(HttpStatus.OK, response.getStatusCode());
        assertNotNull(response.getBody());
        assertEquals(1, response.getBody().size());
        assertEquals("Camilo", response.getBody().get(0).getNombre());
        verify(employeeService, times(1)).findAll();
    }

    @Test
    void create_retornaEmpleadoCreado() {
        Employee input = new Employee(null, "Ana", "PM", 4000.0, "Bogota");
        Employee saved = new Employee(1L,   "Ana", "PM", 4000.0, "Bogota");
        when(employeeService.save(any())).thenReturn(saved);

        ResponseEntity<Employee> response = employeeController.create(input);

        assertEquals(HttpStatus.CREATED, response.getStatusCode());
        assertNotNull(response.getBody());
        assertEquals("Ana", response.getBody().getNombre());
        assertEquals(1L, response.getBody().getId());
    }

    @Test
    void create_retornaEmpleadoConCiudadCorrecta() {
        Employee input = new Employee(null, "Luis", "QA", 2500.0, "Medellin");
        Employee saved = new Employee(2L,   "Luis", "QA", 2500.0, "Medellin");
        when(employeeService.save(any())).thenReturn(saved);

        ResponseEntity<Employee> response = employeeController.create(input);

        assertEquals(HttpStatus.CREATED, response.getStatusCode());
        assertEquals("Medellin", response.getBody().getCiudad());
    }
}