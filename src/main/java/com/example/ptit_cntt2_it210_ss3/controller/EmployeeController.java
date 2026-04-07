package com.example.ptit_cntt2_it210_ss3.controller;

import com.example.ptit_cntt2_it210_ss3.model.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/employees")
public class EmployeeController {

    @GetMapping("/list")
    public String getEmployees(Model model) {
        List<Employee> employees = new ArrayList<>();
        employees.add(new Employee(1, "Nguyễn Văn A", "Đào tạo", 12000));
        employees.add(new Employee(2, "Trần Thị B", "Đào tạo", 8000));
        employees.add(new Employee(3, "Lê Văn C", "Đào tạo", 15000));

        model.addAttribute("employees", employees);
        return "employee-list";
    }
}
