package com.carshowroom.controller;

import com.carshowroom.dto.CheckoutForm;
import com.carshowroom.exception.AppException;
import com.carshowroom.model.Car;
import com.carshowroom.model.CarStatus;
import com.carshowroom.model.Order;
import com.carshowroom.model.User;
import com.carshowroom.service.CarService;
import com.carshowroom.service.OrderService;
import com.carshowroom.service.UserService;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

/**
 * Purchase flow: checkout form and order placement ("buy a car").
 * Reached only by logged-in customers (protected by AuthInterceptor).
 */
@Controller
public class BuyController {

    private final CarService carService;
    private final OrderService orderService;
    private final UserService userService;

    public BuyController(CarService carService, OrderService orderService, UserService userService) {
        this.carService = carService;
        this.orderService = orderService;
        this.userService = userService;
    }

    @GetMapping("/buy/{carId}")
    public String checkoutPage(@PathVariable Long carId, HttpSession session, Model model,
                               RedirectAttributes ra) {
        Car car = carService.getById(carId);
        if (car.getStatus() != CarStatus.AVAILABLE) {
            ra.addFlashAttribute("flashError", "Sorry, this car has already been sold.");
            return "redirect:/cars/" + carId;
        }
        User customer = userService.getById((Long) session.getAttribute("userId"));

        CheckoutForm form = new CheckoutForm();
        form.setCustomerName(customer.getFullName());
        form.setCustomerPhone(customer.getPhone());

        model.addAttribute("car", car);
        model.addAttribute("checkoutForm", form);
        model.addAttribute("pageTitle", "Checkout - " + car.getBrand() + " " + car.getModel());
        return "orders/checkout";
    }

    @PostMapping("/buy/{carId}")
    public String placeOrder(@PathVariable Long carId,
                             @Valid @ModelAttribute("checkoutForm") CheckoutForm form,
                             BindingResult result,
                             HttpSession session,
                             Model model,
                             RedirectAttributes ra) {
        Car car = carService.getById(carId);
        if (result.hasErrors()) {
            model.addAttribute("car", car);
            model.addAttribute("pageTitle", "Checkout - " + car.getBrand() + " " + car.getModel());
            return "orders/checkout";
        }
        User customer = userService.getById((Long) session.getAttribute("userId"));
        try {
            Order saved = orderService.placeOrder(carId, customer, form);
            ra.addFlashAttribute("flashSuccess", "Order #" + saved.getId()
                    + " placed successfully! Our team will contact you shortly.");
        } catch (AppException e) {
            ra.addFlashAttribute("flashError", e.getMessage());
            return "redirect:/cars/" + carId;
        }
        return "redirect:/my-orders";
    }
}
