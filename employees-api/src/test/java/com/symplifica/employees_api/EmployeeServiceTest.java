package com.symplifica.employees_api;

import com.symplifica.employees_api.model.Employee;
import com.symplifica.employees_api.repository.EmployeeRepository;
import com.symplifica.employees_api.service.EmployeeServiceImpl;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class EmployeeServiceTest {

    @Mock
    private EmployeeRepository repository;

    @InjectMocks
    private EmployeeServiceImpl service;

    @Test
    void findAll_retornaListaDeEmpleados() {
        List<Employee> mock = List.of(
            new Employee(1L, "Camilo", "Dev", 3000.0, "Bucaramanga")
        );
        when(repository.findAll()).thenReturn(mock);

        List<Employee> result = service.findAll();

        assertEquals(1, result.size());
        assertEquals("Camilo", result.get(0).getNombre());
        verify(repository, times(1)).findAll();
    }

    @Test
    void findAll_retornaListaVaciaSiNoHayEmpleados() {
        when(repository.findAll()).thenReturn(List.of());

        List<Employee> result = service.findAll();

        assertTrue(result.isEmpty());
    }

    @Test
    void save_persisteEmpleadoCorrectamente() {
        Employee input  = new Employee(null, "Luis", "QA", 2500.0, "Medellin");
        Employee saved  = new Employee(1L,   "Luis", "QA", 2500.0, "Medellin");
        when(repository.save(input)).thenReturn(saved);

        Employee result = service.save(input);

        assertNotNull(result.getId());
        assertEquals("Luis", result.getNombre());
        verify(repository, times(1)).save(input);
    }
}