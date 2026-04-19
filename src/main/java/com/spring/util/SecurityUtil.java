package com.spring.util;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Component;

/**
 * Security Utility Class for Labnex Diagnostics
 * Provides encryption, validation, and authentication helpers
 */
@Component
public class SecurityUtil {

    private static final BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder(10);

    /**
     * Encodes a password using BCrypt
     * @param rawPassword The plain text password
     * @return The encoded password hash
     */
    public static String encodePassword(String rawPassword) {
        if (rawPassword == null || rawPassword.isEmpty()) {
            throw new IllegalArgumentException("Password cannot be null or empty");
        }
        return passwordEncoder.encode(rawPassword);
    }

    /**
     * Validates if a raw password matches an encoded password
     * @param rawPassword The plain text password to verify
     * @param encodedPassword The stored encoded password hash
     * @return true if the password matches, false otherwise
     */
    public static boolean validatePassword(String rawPassword, String encodedPassword) {
        if (rawPassword == null || encodedPassword == null) {
            return false;
        }
        return passwordEncoder.matches(rawPassword, encodedPassword);
    }

    /**
     * Validates password strength
     * Requirements: At least 8 characters, 1 uppercase, 1 lowercase, 1 digit, 1 special char
     * @param password The password to validate
     * @return true if password meets requirements, false otherwise
     */
    public static boolean isPasswordStrong(String password) {
        if (password == null || password.length() < 8) {
            return false;
        }
        
        boolean hasUppercase = password.matches(".*[A-Z].*");
        boolean hasLowercase = password.matches(".*[a-z].*");
        boolean hasDigit = password.matches(".*\\d.*");
        boolean hasSpecialChar = password.matches(".*[!@#$%^&*()_+\\-=\\[\\]{};:,.<>?].*");
        
        return hasUppercase && hasLowercase && hasDigit && hasSpecialChar;
    }

    /**
     * Sanitizes user input to prevent XSS attacks
     * @param input The user input to sanitize
     * @return The sanitized string
     */
    public static String sanitizeInput(String input) {
        if (input == null) {
            return null;
        }
        return input.replaceAll("[<>\"'%;()&+]", "");
    }

    /**
     * Validates email format
     * @param email The email to validate
     * @return true if email is valid format, false otherwise
     */
    public static boolean isValidEmail(String email) {
        if (email == null) {
            return false;
        }
        String emailRegex = "^[A-Za-z0-9+_.-]+@(.+)$";
        return email.matches(emailRegex);
    }

    /**
     * Validates mobile number format (10 digits)
     * @param mobile The mobile number to validate
     * @return true if mobile is valid, false otherwise
     */
    public static boolean isValidMobile(String mobile) {
        if (mobile == null) {
            return false;
        }
        return mobile.matches("^[6-9]\\d{9}$");
    }

    /**
     * Generates a random OTP
     * @param length The length of OTP to generate
     * @return A random OTP string
     */
    public static String generateOTP(int length) {
        java.util.Random random = new java.util.Random();
        StringBuilder otp = new StringBuilder();
        for (int i = 0; i < length; i++) {
            otp.append(random.nextInt(10));
        }
        return otp.toString();
    }

    /**
     * Generates a unique token for password reset or email verification
     * @return A 32-character hexadecimal token
     */
    public static String generateToken() {
        return java.util.UUID.randomUUID().toString().replace("-", "");
    }

    /**
     * Checks if a token has expired (24 hours)
     * @param createdTime The timestamp when token was created
     * @return true if token has expired, false otherwise
     */
    public static boolean isTokenExpired(long createdTime) {
        long currentTime = System.currentTimeMillis();
        long expirationTime = 24 * 60 * 60 * 1000; // 24 hours
        return (currentTime - createdTime) > expirationTime;
    }

    /**
     * Checks if a token has expired in minutes
     * @param createdTime The timestamp when token was created
     * @param expirationMinutes The number of minutes before expiration
     * @return true if token has expired, false otherwise
     */
    public static boolean isTokenExpired(long createdTime, int expirationMinutes) {
        long currentTime = System.currentTimeMillis();
        long expirationTime = expirationMinutes * 60 * 1000L;
        return (currentTime - createdTime) > expirationTime;
    }

}
