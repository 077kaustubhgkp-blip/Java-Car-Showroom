package com.carshowroom.controller;

import com.carshowroom.model.Role;
import com.carshowroom.service.OrderService;
import com.carshowroom.service.ReportService;
import com.carshowroom.service.TestDriveService;
import com.carshowroom.service.UserService;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Admin dashboard, customer list and sales reports (with Chart.js data).
 */
@Controller
@RequestMapping("/admin")
public class AdminController {

    private final ReportService reportService;
    private final OrderService orderService;
    private final TestDriveService testDriveService;
    private final UserService userService;
    private final ObjectMapper objectMapper;

    public AdminController(ReportService reportService, OrderService orderService,
                           TestDriveService testDriveService, UserService userService,
                           ObjectMapper objectMapper) {
        this.reportService = reportService;
        this.orderService = orderService;
        this.testDriveService = testDriveService;
        this.userService = userService;
        this.objectMapper = objectMapper;
    }

    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        model.addAttribute("stats", reportService.dashboard());
        model.addAttribute("recentOrders", orderService.getRecent());
        model.addAttribute("recentTestDrives", testDriveService.getRecent());
        model.addAttribute("pageTitle", "Admin Dashboard");
        return "admin/dashboard";
    }

    @GetMapping("/users")
    public String users(Model model) {
        model.addAttribute("users", userService.getAllCustomers());
        model.addAttribute("pageTitle", "Registered Customers");
        return "admin/users";
    }

    @GetMapping("/reports")
    public String reports(Model model) {
        List<Object[]> byBrand = reportService.revenueByBrand();

        Map<String, Object> brandChart = new LinkedHashMap<>();
        brandChart.put("labels", byBrand.stream().map(row -> (String) row[0]).toList());
        brandChart.put("amounts", byBrand.stream()
                .map(row -> row[1] == null ? 0 : ((Number) row[1]).intValue()).toList());

        Map<String, Long> byStatus = reportService.ordersByStatus();
        Map<String, Object> statusChart = new LinkedHashMap<>();
        statusChart.put("labels", new ArrayList<>(byStatus.keySet()));
        statusChart.put("amounts", new ArrayList<>(byStatus.values()));

        Map<String, BigDecimal> monthly = reportService.monthlyRevenue();
        Map<String, Object> monthChart = new LinkedHashMap<>();
        monthChart.put("labels", new ArrayList<>(monthly.keySet()));
        monthChart.put("amounts", new ArrayList<>(monthly.values()));

        try {
            model.addAttribute("brandJson", objectMapper.writeValueAsString(brandChart));
            model.addAttribute("statusJson", objectMapper.writeValueAsString(statusChart));
            model.addAttribute("monthJson", objectMapper.writeValueAsString(monthChart));
        } catch (JsonProcessingException e) {
            throw new IllegalStateException("Could not serialise report data", e);
        }

        Map<String, Object> stats = reportService.dashboard();
        Object revenueRaw = stats.get("totalRevenue");
        BigDecimal totalRevenue = revenueRaw instanceof BigDecimal revenue ? revenue : BigDecimal.ZERO;
        long totalOrders = byStatus.values().stream().mapToLong(Long::longValue).sum()
                - byStatus.getOrDefault("Cancelled", 0L);
        BigDecimal avgOrderValue = totalOrders > 0
                ? totalRevenue.divide(BigDecimal.valueOf(totalOrders), 0, RoundingMode.HALF_UP)
                : BigDecimal.ZERO;

        model.addAttribute("brandTable", byBrand);
        model.addAttribute("totalRevenue", totalRevenue);
        model.addAttribute("totalOrders", totalOrders);
        model.addAttribute("avgOrderValue", avgOrderValue);
        model.addAttribute("pageTitle", "Sales Reports");
        return "admin/reports";
    }
}
