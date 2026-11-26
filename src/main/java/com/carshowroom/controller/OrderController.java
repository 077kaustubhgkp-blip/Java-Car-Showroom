package com.carshowroom.controller;

import com.carshowroom.exception.AppException;
import com.carshowroom.service.OrderService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

/**
 * Customer order history and self-service cancellation.
 */
@Controller
public class OrderController {

    private final OrderService orderService;

    public OrderController(OrderService orderService) {
        this.orderService = orderService;
    }

    @GetMapping("/my-orders")
    public String myOrders(HttpSession session, Model model) {
        Long userId = (Long) session.getAttribute("userId");
        model.addAttribute("orders", orderService.getOrdersOfCustomer(userId));
        model.addAttribute("pageTitle", "My Orders");
        return "orders/my-orders";
    }

    @PostMapping("/my-orders/{id}/cancel")
    public String cancelOrder(@PathVariable Long id, HttpSession session, RedirectAttributes ra) {
        Long userId = (Long) session.getAttribute("userId");
        try {
            orderService.cancelByCustomer(id, userId);
            ra.addFlashAttribute("flashSuccess", "Order #" + id + " has been cancelled.");
        } catch (AppException e) {
            ra.addFlashAttribute("flashError", e.getMessage());
        }
        return "redirect:/my-orders";
    }
}
