package com.spring.util;

import java.util.regex.Pattern;

public class ValidationUtil {

    // Regex for: 8+ chars, 1 Upper, 1 Lower, 1 Digit, 1 Special Char
    private static final String PASSWORD_PATTERN = "^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=!])(?=\\S+$).{8,}$";

    public static boolean isValidPassword(String password) {
        if (password == null) return false;
        return Pattern.matches(PASSWORD_PATTERN, password);
    }

    public static boolean isPositive(double value) {
        return value > 0;
    }

    public static boolean isValidMobile(String mobile) {
        return mobile != null && mobile.matches("\\d{10}");
    }
}