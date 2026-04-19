package com.spring.util;

import java.security.SecureRandom;
import java.time.LocalDateTime;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

public class OTPGenerator {

    private static final SecureRandom random = new SecureRandom();
    private static final Map<String, OTPData> otpStore = new ConcurrentHashMap<>();

    public static String generateOTP(String mobile) {
        String otp = String.format("%06d", random.nextInt(1000000));
        otpStore.put(mobile, new OTPData(otp, LocalDateTime.now().plusMinutes(10)));
        return otp;
    }

    public static boolean validateOTP(String mobile, String userOtp) {
        OTPData data = otpStore.get(mobile);
        if (data != null && data.otp.equals(userOtp)) {
            if (LocalDateTime.now().isBefore(data.expiry)) {
                otpStore.remove(mobile); 
                return true;
            }
        }
        return false;
    }

    private static class OTPData {
        String otp;
        LocalDateTime expiry;
        OTPData(String otp, LocalDateTime expiry) {
            this.otp = otp;
            this.expiry = expiry;
        }
    }
}