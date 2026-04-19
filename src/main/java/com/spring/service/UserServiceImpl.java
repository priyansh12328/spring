package com.spring.service;

import com.spring.dao.UserDao;
import com.spring.entity.User;
import com.spring.util.EmailUtil;
import com.spring.util.UIDGenerator;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserDao userDao;

    @Autowired
    private EmailUtil emailUtil;

    // BCrypt password encoder — no need for Spring Security dependency, just the encoder
    private BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

    // ==================== REGISTER ====================
    @Override
    @Transactional
    public void registerUser(User user) {
        // 1. Hash the password
        String hashedPassword = passwordEncoder.encode(user.getPassword());
        user.setPassword(hashedPassword);

        // 2. Generate verification token only if not already verified
        if (!user.isVerified()) {
            String token = UIDGenerator.generateVerificationToken();
            user.setVerificationToken(token);
            System.out.println("✓ User registered (unverified): " + user.getEmail() + " with token: " + token);
        } else {
            // Direct registration without email verification
            user.setVerificationToken(null);
            System.out.println("✓ User registered (verified): " + user.getEmail());
        }

        // 3. Set role as PATIENT if not already set
        if (user.getRole() == null) {
            user.setRole(User.Role.PATIENT);
        }

        // 4. Save user
        userDao.saveUser(user);
    }

    // ==================== SEND VERIFICATION EMAIL ====================
    @Override
    @Transactional(readOnly = true)
    public void sendVerificationEmail(int userId) {
        User user = userDao.findById(userId);
        if (user != null && user.getVerificationToken() != null) {
            // Send email with verification token
            emailUtil.sendVerificationEmail(user.getEmail(), user.getVerificationToken());
            System.out.println("✓ Verification email sent to: " + user.getEmail());
        } else {
            System.err.println("❌ User or token not found for ID: " + userId);
        }
    }

    // ==================== VERIFY EMAIL ====================
    @Override
    @Transactional
    public boolean verifyEmail(String token) {
        User user = userDao.findByVerificationToken(token);
        if (user != null && !user.isVerified()) {
            user.setVerified(true);
            user.setVerificationToken(null); // Clear token after verification
            userDao.updateUser(user);
            System.out.println("✓ Email verified for: " + user.getEmail());
            return true;
        }
        System.err.println("❌ Verification failed for token: " + token);
        return false;
    }

    // ==================== GET USER BY VERIFICATION TOKEN ====================
    @Override
    @Transactional(readOnly = true)
    public User getUserByVerificationToken(String token) {
        return userDao.findByVerificationToken(token);
    }

    // ==================== FIND BY VERIFICATION TOKEN ====================
    @Override
    @Transactional(readOnly = true)
    public User findByVerificationToken(String token) {
        return userDao.findByVerificationToken(token);
    }

    // ==================== UPDATE USER ====================
    @Override
    @Transactional
    public void updateUser(User user) {
        userDao.updateUser(user);
        System.out.println("✓ User updated: " + user.getEmail());
    }

    // ==================== LOGIN ====================
    @Override
    @Transactional(readOnly = true)
    public User login(String email, String password, User.Role role) {
        User user = userDao.findByEmail(email);

        if (user == null) {
            return null; // User not found
        }

        if (user.getRole() != role) {
            return null; // Role mismatch
        }

        if (!user.isVerified()) {
            System.err.println("❌ Email not verified for user: " + email);
            return null; // Email not verified
        }

        // Compare passwords using BCrypt
        if (passwordEncoder.matches(password, user.getPassword())) {
            System.out.println("✓ Login successful for: " + email);
            return user; // Login successful
        }

        System.err.println("❌ Invalid password for user: " + email);
        return null; // Wrong password
    }

    // ==================== FIND ====================
    @Override
    @Transactional(readOnly = true)
    public User findByEmail(String email) {
        return userDao.findByEmail(email);
    }

    @Override
    @Transactional(readOnly = true)
    public User findById(int userId) {
        return userDao.findById(userId);
    }
}
