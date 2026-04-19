package com.spring.util;

import java.time.Year;
import java.util.UUID;
import java.util.concurrent.ThreadLocalRandom;

public class UIDGenerator {

    
    public static String generateAppointmentUid() {
        int currentYear = Year.now().getValue();
        int randomNumber = ThreadLocalRandom.current().nextInt(100000, 999999);
        return "DIA-" + currentYear + "-APT-" + randomNumber;
    }

    // ==================== EMAIL VERIFICATION TOKEN ====================
    // 6-Digit numeric code for email verification (simple and user-friendly)
    public static String generateVerificationToken() {
        int randomCode = ThreadLocalRandom.current().nextInt(100000, 999999);
        return String.valueOf(randomCode);
    }

    // ==================== PAYMENT TRANSACTION ID ====================
    // Mock transaction ID for payment gateway (replace with real gateway ID in production)
    public static String generateTransactionId() {
        return "TXN-" + UUID.randomUUID().toString().replace("-", "").substring(0, 16).toUpperCase();
    }
}
