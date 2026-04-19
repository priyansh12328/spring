package com.spring.controller;

import com.spring.entity.Patient;
import com.spring.entity.User;
import com.spring.service.PatientService;
import com.spring.service.UserService;
import com.spring.service.AdminService;
import com.spring.entity.Admin;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpSession;

@Controller
public class LoginController {

    @Autowired
    private UserService userService;

    @Autowired
    private PatientService patientService;

    @Autowired
    private AdminService adminService;

    // ==================== INDEX PAGE ====================
    @GetMapping("/")
    public String index() {
        return "index";
    }

    // ==================== LOGIN PAGE ====================
    @GetMapping("/login")
    public String loginPage(Model model) {
        model.addAttribute("message", "");
        model.addAttribute("errorMessage", "");
        return "login";
    }

    // ==================== LOGIN PROCESS ====================
    @PostMapping("/login")
    public String processLogin(
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            @RequestParam("role") String role,       // ADMIN or PATIENT
            HttpSession session,
            Model model) {

        try {
            if (role.equals("ADMIN")) {
                // Admin login
                System.out.println(" Admin login attempt: " + email);
                Admin admin = adminService.loginAdmin(email, password);
                if (admin != null) {
                    System.out.println(" Admin login successful: " + email);
                    session.setAttribute("adminId", admin.getAdminId());
                    session.setAttribute("adminName", admin.getName());
                    session.setAttribute("adminEmail", admin.getEmail());
                    session.setAttribute("userRole", "ADMIN");
                    return "redirect:/admin/dashboard";
                } else {
                    System.out.println(" Admin login failed: " + email);
                    model.addAttribute("errorMessage", "Invalid admin email or password.");
                    return "login";
                }
            } else {
                // Patient login
                System.out.println(" Patient login attempt: " + email);
                User user = userService.login(email, password, User.Role.PATIENT);
                if (user != null) {
                    System.out.println(" User authenticated: " + email + " (ID: " + user.getUserId() + ")");
                    Patient patient = patientService.findByUserId(user.getUserId());
                    if (patient != null) {
                        System.out.println(" Patient profile found: " + patient.getName());
                        session.setAttribute("userId", user.getUserId());
                        session.setAttribute("patientId", patient.getPatientId());
                        session.setAttribute("patientName", patient.getName());
                        session.setAttribute("patientEmail", user.getEmail());
                        session.setAttribute("userRole", "PATIENT");
                        return "redirect:/patient/dashboard";
                    } else {
                        System.out.println(" Patient profile not found for user ID: " + user.getUserId());
                        model.addAttribute("errorMessage", "Patient profile not found. Please complete registration again.");
                        return "login";
                    }
                } else {
                    System.out.println(" Patient login failed: " + email);
                    model.addAttribute("errorMessage", "Invalid email or password. Please check and try again.");
                    return "login";
                }
            }
        } catch (Exception e) {
            System.err.println(" Login error: " + e.getMessage());
            e.printStackTrace();
            model.addAttribute("errorMessage", "Login failed. Please try again.");
            return "login";
        }
    }

    // ==================== REGISTER PAGE ====================
    @GetMapping("/register")
    public String registerPage(Model model) {
        model.addAttribute("patient", new Patient());
        model.addAttribute("errorMessage", "");
        return "register";
    }

    // ==================== REGISTER PROCESS (With Full Details) ====================
    @PostMapping("/register")
    public String processRegister(
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            @RequestParam("age") String ageStr,
            @RequestParam("mobile") String mobile,
            @RequestParam("address") String address,
            @RequestParam("gender") String gender,
            Model model) {

        try {
            // 1. Validate name - only letters and spaces allowed
            if (name == null || name.trim().isEmpty()) {
                model.addAttribute("errorMessage", "Name is required.");
                return "register";
            }
            if (!name.matches("[a-zA-Z\\s]+")) {
                model.addAttribute("errorMessage", "Name must contain only letters and spaces (no numbers or special characters).");
                return "register";
            }

            // 2. Validate email - must end with @gmail.com
            if (email == null || !email.matches("[a-zA-Z0-9._%+-]+@gmail\\.com")) {
                model.addAttribute("errorMessage", "Email must end with @gmail.com");
                return "register";
            }

            // 3. Validate mobile - must start with 6-9 and be 10 digits
            if (mobile == null || !mobile.matches("[6-9][0-9]{9}")) {
                model.addAttribute("errorMessage", "Mobile must start with 6-9 and contain exactly 10 digits.");
                return "register";
            }

            // 4. Validate age
            int age;
            try {
                age = Integer.parseInt(ageStr);
                if (age < 1 || age > 150) {
                    model.addAttribute("errorMessage", "Age must be between 1 and 150.");
                    return "register";
                }
            } catch (NumberFormatException e) {
                model.addAttribute("errorMessage", "Age must be a valid number.");
                return "register";
            }

            // 5. Validate gender
            if (gender == null || gender.isEmpty()) {
                model.addAttribute("errorMessage", "Gender is required.");
                return "register";
            }

            // 6. Check if email already exists (email must be unique)
            User existingUser = userService.findByEmail(email);
            if (existingUser != null) {
                model.addAttribute("errorMessage", "Email already registered. Please use another email.");
                return "register";
            }

            // 7. Create User
            User user = new User();
            user.setEmail(email);
            user.setUsername(email.split("@")[0]);  // Set username from email (before @)
            user.setPassword(password);
            user.setRole(User.Role.PATIENT);
            user.setVerified(true);  // Directly verified
            userService.registerUser(user);
            System.out.println("✓ User created: " + email + " (ID: " + user.getUserId() + ")");

            // 8. Create Patient profile
            Patient patient = new Patient();
            patient.setUser(user);
            patient.setName(name);
            patient.setMobile(mobile);
            patient.setAge(age);
            patient.setAddress(address);
            patient.setGender(Patient.Gender.valueOf(gender));
            patientService.savePatient(patient);
            System.out.println(" Patient profile created: " + name);

            model.addAttribute("message", "Registration completed successfully! Please login with your credentials.");
            return "login";
        } catch (Exception e) {
            System.err.println(" Registration error: " + e.getMessage());
            e.printStackTrace();
            if (e.getMessage() != null && e.getMessage().contains("Duplicate entry")) {
                model.addAttribute("errorMessage", "Email already registered. Please use another email.");
            } else {
                model.addAttribute("errorMessage", "Registration failed. Please try again.");
            }
            return "register";
        }
    }

    // ==================== LOGOUT ====================
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
// Email:    admin@labnex.com
// Password: Admin@123