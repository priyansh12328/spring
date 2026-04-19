package com.spring.util;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

public class RateLimiter {

    private static final Map<String, Integer> attempts = new ConcurrentHashMap<>();
    private static final int MAX_ATTEMPTS = 5;

    public static boolean isBlocked(String key) {
        Integer count = attempts.get(key);
        return count != null && count >= MAX_ATTEMPTS;
    }

    public static void addAttempt(String key) {
        attempts.put(key, attempts.getOrDefault(key, 0) + 1);
    }

    public static void clearAttempts(String key) {
        attempts.remove(key);
    }
}