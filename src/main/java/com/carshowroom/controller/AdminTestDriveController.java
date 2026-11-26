package com.carshowroom.controller;

import com.carshowroom.exception.AppException;
import com.carshowroom.model.TestDriveStatus;
import com.carshowroom.service.TestDriveService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

/**
 * Admin management of customer test drive bookings.
 */
@Controller
@RequestMapping("/admin/test-drives")
public class AdminTestDriveController {

    private final TestDriveService testDriveService;

    public AdminTestDriveController(TestDriveService testDriveService) {
        this.testDriveService = testDriveService;
    }

    @GetMapping
    public String listBookings(Model model) {
        model.addAttribute("bookings", testDriveService.getAll());
        model.addAttribute("allStatuses", TestDriveStatus.values());
        model.addAttribute("pageTitle", "Test Drive Bookings");
        return "admin/test-drives";
    }

    @PostMapping("/{id}/status")
    public String updateStatus(@PathVariable Long id, @RequestParam String newStatus, RedirectAttributes ra) {
        try {
            TestDriveStatus next = TestDriveStatus.valueOf(newStatus);
            testDriveService.updateStatus(id, next);
            ra.addFlashAttribute("flashSuccess", "Booking #" + id + " marked as " + next.getDisplayName() + ".");
        } catch (IllegalArgumentException e) {
            ra.addFlashAttribute("flashError", "Invalid status value.");
        } catch (AppException e) {
            ra.addFlashAttribute("flashError", e.getMessage());
        }
        return "redirect:/admin/test-drives";
    }
}
