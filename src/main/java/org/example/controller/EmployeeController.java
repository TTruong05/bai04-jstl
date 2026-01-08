package org.example.controller;

import org.example.model.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
public class EmployeeController {

    @GetMapping("/employees")
    public String showEmployees(Model model) {

        List<Employee> list = List.of(
                new Employee(1, "An", 800),
                new Employee(2, "Bình", 1200),
                new Employee(3, "Chi", 1500),
                new Employee(4, "Dũng", 900),
                new Employee(5, "Hà", 2000)
        );

        model.addAttribute("employees", list);
        return "list-employees";
    }
}
