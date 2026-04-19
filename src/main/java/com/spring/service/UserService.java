package com.spring.service;

import com.spring.entity.User;

public interface UserService {

    // Register a new patient user (hashes password, generates verification token, sends email)
    void registerUser(User user);

    // Verify email using token
    boolean verifyEmail(String token);

    // Send verification email with token
    void sendVerificationEmail(int userId);

    // Get user by verification token
    User getUserByVerificationToken(String token);

    // Find user by verification token
    User findByVerificationToken(String token);

    // Update user details
    void updateUser(User user);

    // Login: returns user if credentials match, null otherwise
    User login(String email, String password, User.Role role);

    User findByEmail(String email);

    User findById(int userId);
}
