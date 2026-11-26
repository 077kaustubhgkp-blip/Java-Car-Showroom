package com.carshowroom.controller;

import com.carshowroom.exception.AppException;
import com.carshowroom.model.Car;
import com.carshowroom.model.CarStatus;
import com.carshowroom.model.TestDrive;
import com.carshowroom.model.User;
import com.carshowroom.service.CarService;
import com.carshowroom.service.TestDriveService;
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

import java.time.LocalDate;

/**
 * Test drive booking flow for customers.
 */
@Controller
public class TestDriveController {

    private static final String[] TIME_SLOTS = {
            "10:00 AM - 12:00 PM", "12:00 PM - 03:00 PM", "03:00 PM - 05:00 PM", "05:00 PM - 07:00 PM"
    };

    private final CarService carService;
    private final TestDriveService testDriveService;
    private final UserService userService;

    public TestDriveController(CarService carService, TestDriveService testDriveService, UserService userService) {
        this.carService = carService;
        this.testDriveService = testDriveService;
        this.userService = userService;
    }

    @GetMapping("/test-drive/{carId}")
    public String bookingForm(@PathVariable Long carId, HttpSession session, Model model, RedirectAttributes ra) {
        Car car = carService.getById(carId);
        if (car.getStatus() != CarStatus.AVAILABLE) {
            ra.addFlashAttribute("flashError", "Test drives can only be booked for available cars.");
            return "redirect:/cars/" + carId;
        }
        User customer = userService.getById((Long) session.getAttribute("userId"));

        TestDrive testDrive = new TestDrive();
        testDrive.setName(customer.getFullName());
        testDrive.setPhone(customer.getPhone());

        model.addAttribute("car", car);
        model.addAttribute("testDrive", testDrive);
        model.addAttribute("timeSlots", TIME_SLOTS);
        model.addAttribute("today", LocalDate.now().toString());
        model.addAttribute("pageTitle", "Book a Test Drive - " + car.getBrand() + " " + car.getModel());
        return "testdrive/form";
    }

    @PostMapping("/test-drive/{carId}")
    public String book(@PathVariable Long carId,
                       @Valid @ModelAttribute("testDrive") TestDrive testDrive,
                       BindingResult result,
                       HttpSession session,
                       Model model,
                       RedirectAttributes ra) {
        Car car = carService.getById(carId);
        if (result.hasErrors()) {
            model.addAttribute("car", car);
            model.addAttribute("timeSlots", TIME_SLOTS);
            model.addAttribute("today", LocalDate.now().toString());
            model.addAttribute("pageTitle", "Book a Test Drive - " + car.getBrand() + " " + car.getModel());
            return "testdrive/form";
        }
        User customer = userService.getById((Long) session.getAttribute("userId"));
        try {
            TestDrive saved = testDriveService.book(carId, customer, testDrive);
            ra.addFlashAttribute("flashSuccess", "Test drive booked! Booking #" + saved.getId()
                    + " - our team will confirm the slot shortly.");
        } catch (AppException e) {
            ra.addFlashAttribute("flashError", e.getMessage());
            return "redirect:/cars/" + carId;
        }
        return "redirect:/my-test-drives";
    }

    @GetMapping("/my-test-drives")
    public String myTestDrives(HttpSession session, Model model) {
        Long userId = (Long) session.getAttribute("userId");
        model.addAttribute("bookings", testDriveService.getBookingsOfCustomer(userId));
        model.addAttribute("pageTitle", "My Test Drives");
        return "testdrive/my-test-drives";
    }
}
