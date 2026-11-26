package com.carshowroom.controller;

import com.carshowroom.exception.AppException;
import com.carshowroom.model.OrderStatus;
import com.carshowroom.service.OrderService;
import com.carshowroom.service.ReportService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

/**
 * Admin order management: filter by status and advance the order lifecycle.
 */
@Controller
@RequestMapping("/admin/orders")
public class AdminOrderController {

    private final OrderService orderService;
    private final ReportService reportService;

    public AdminOrderController(OrderService orderService, ReportService reportService) {
        this.orderService = orderService;
        this.reportService = reportService;
    }

    @GetMapping
    public String listOrders(@RequestParam(required = false) String status, Model model) {
        OrderStatus selected = null;
        if (status != null && !status.isBlank()) {
            try {
                selected = OrderStatus.valueOf(status);
            } catch (IllegalArgumentException ignored) {
                // unknown filter value -> show all
            }
        }
        model.addAttribute("orders", orderService.getAllOrders(selected));
        model.addAttribute("statusCounts", reportService.ordersByStatus());
        model.addAttribute("allStatuses", OrderStatus.values());
        model.addAttribute("selectedStatus", status == null ? "" : status);
        model.addAttribute("pageTitle", "Manage Orders");
        return "admin/orders";
    }

    @PostMapping("/{id}/status")
    public String updateStatus(@PathVariable Long id, @RequestParam String newStatus, RedirectAttributes ra) {
        try {
            OrderStatus next = OrderStatus.valueOf(newStatus);
            orderService.updateStatus(id, next);
            ra.addFlashAttribute("flashSuccess", "Order #" + id + " marked as " + next.getDisplayName() + ".");
        } catch (IllegalArgumentException e) {
            ra.addFlashAttribute("flashError", "Invalid status value.");
        } catch (AppException e) {
            ra.addFlashAttribute("flashError", e.getMessage());
        }
        return "redirect:/admin/orders";
    }
}
