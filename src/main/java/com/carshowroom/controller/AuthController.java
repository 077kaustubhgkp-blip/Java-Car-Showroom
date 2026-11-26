package com.carshowroom.controller;

import com.carshowroom.exception.AppException;
import com.carshowroom.model.Role;
import com.carshowroom.model.User;
import com.carshowroom.service.UserService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

/**
 * Registration, login and logout. Authentication state is kept in the
 * HttpSession (userId / userName / userRole).
 */
@Controller
public class AuthController {

    private final UserService userService;

    public AuthController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping("/login")
    public String loginPage(HttpSession session) {
        if (session.getAttribute("userId") != null) {
            return "redirect:/cars";
        }
        return "auth/login";
    }

    @PostMapping("/login")
    public String login(@RequestParam String email,
                        @RequestParam String password,
                        HttpSession session,
                        RedirectAttributes ra) {
        User user = userService.authenticate(email, password);
        if (user == null) {
            ra.addFlashAttribute("flashError", "Invalid email or password. Please try again.");
            return "redirect:/login";
        }
        session.setAttribute("userId", user.getId());
        session.setAttribute("userName", user.getFullName());
        session.setAttribute("userRole", user.getRole().name());
        ra.addFlashAttribute("flashSuccess", "Welcome back, " + user.getFullName() + "!");
        return user.getRole() == Role.ADMIN ? "redirect:/admin/dashboard" : "redirect:/cars";
    }

    @GetMapping("/register")
    public String registerPage(Model model, HttpSession session) {
        if (session.getAttribute("userId") != null) {
            return "redirect:/cars";
        }
        model.addAttribute("user", new User());
        return "auth/register";
    }

    @PostMapping("/register")
    public String register(@Valid @ModelAttribute("user") User user,
                           BindingResult result,
                           @RequestParam String confirmPassword,
                           RedirectAttributes ra,
                           HttpServletRequest request) {
        if (user.getPassword() != null && !user.getPassword().equals(confirmPassword)) {
            result.rejectValue("password", "error.user", "Passwords do not match");
        }
        if (result.hasErrors()) {
            return "auth/register";
        }
        try {
            userService.register(user);
        } catch (AppException e) {
            result.rejectValue("email", "error.user", e.getMessage());
            return "auth/register";
        }
        ra.addFlashAttribute("flashSuccess", "Account created successfully! Please login to continue.");
        return "redirect:/login";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login?msg=You have been logged out successfully";
    }
}
