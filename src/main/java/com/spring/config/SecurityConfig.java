package com.spring.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

/**
 * Spring Security Configuration for Labnex Diagnostics
 * Provides password encoding and security utilities
 */
@Configuration
public class SecurityConfig {

    /**
     * BCrypt Password Encoder for secure password hashing
     * Strength: 10 (default, balanced between security and performance)
     * Suitable for production use
     */
    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder(10);
    }

    /**
     * Password validation utility
     * Checks if a plain password matches the encoded password
     */
    public boolean validatePassword(String rawPassword, String encodedPassword) {
        return passwordEncoder().matches(rawPassword, encodedPassword);
    }

    /**
     * Encodes a password using BCrypt
     * Use this before saving passwords to the database
     */
    public String encodePassword(String rawPassword) {
        return passwordEncoder().encode(rawPassword);
    }

}
