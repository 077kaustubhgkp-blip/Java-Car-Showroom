package com.carshowroom.service;

import com.carshowroom.exception.AppException;
import com.carshowroom.model.Role;
import com.carshowroom.model.User;
import com.carshowroom.repository.UserRepository;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Business logic for registration, login and customer management.
 */
@Service
public class UserService {

    private final UserRepository userRepository;
    private final BCryptPasswordEncoder passwordEncoder;

    public UserService(UserRepository userRepository, BCryptPasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
    }

    /** Registers a new CUSTOMER after checking the email is unique. */
    @Transactional
    public User register(User user) {
        String email = user.getEmail().trim().toLowerCase();
        if (userRepository.existsByEmail(email)) {
            throw new AppException("An account already exists with this email. Please login instead.");
        }
        user.setEmail(email);
        user.setFullName(user.getFullName().trim());
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        user.setRole(Role.CUSTOMER);
        return userRepository.save(user);
    }

    /** Verifies email + password. Returns null when credentials are wrong. */
    public User authenticate(String email, String password) {
        if (email == null || password == null) {
            return null;
        }
        return userRepository.findByEmail(email.trim().toLowerCase())
                .filter(u -> passwordEncoder.matches(password, u.getPassword()))
                .orElse(null);
    }

    public User getById(Long id) {
        return userRepository.findById(id)
                .orElseThrow(() -> new AppException("User account not found. Please login again."));
    }

    public List<User> getAllCustomers() {
        return userRepository.findByRoleOrderByCreatedAtDesc(Role.CUSTOMER);
    }

    public long countCustomers() {
        return userRepository.countByRole(Role.CUSTOMER);
    }
}
