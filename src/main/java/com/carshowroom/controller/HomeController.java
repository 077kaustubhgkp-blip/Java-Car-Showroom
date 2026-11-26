package com.carshowroom.controller;

import com.carshowroom.model.Role;
import com.carshowroom.model.User;
import com.carshowroom.repository.UserRepository;
import com.carshowroom.service.CarService;
import com.carshowroom.service.ReportService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

/**
 * Public home page with hero search, showroom statistics and featured cars.
 */
@Controller
public class HomeController {

    private final CarService carService;
    private final ReportService reportService;
    private final UserRepository userRepository;

    public HomeController(CarService carService, ReportService reportService, UserRepository userRepository) {
        this.carService = carService;
        this.reportService = reportService;
        this.userRepository = userRepository;
    }

    @GetMapping({"/", "/home"})
    public String home(Model model) {
        model.addAttribute("pageTitle", "Find Your Perfect Drive");
        model.addAttribute("featuredCars", carService.getFeatured());
        model.addAttribute("brands", carService.getBrands());
        model.addAttribute("stats", reportService.homeStats());
        model.addAttribute("latestCustomers", userRepository.findByRoleOrderByCreatedAtDesc(Role.CUSTOMER).size());
        return "index";
    }
}
