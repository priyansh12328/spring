package com.spring.config;

import com.spring.entity.Admin;
import com.spring.service.AdminService;
import jakarta.annotation.PostConstruct;
import org.springframework.stereotype.Component;

@Component
public class DataInitializer {

    private final AdminService adminService;

    public DataInitializer(AdminService adminService) {
        this.adminService = adminService;
    }

    @PostConstruct
    public void initialize() {
        try {
            Admin existingAdmin = adminService.findByEmail("admin@labnex.com");

            if (existingAdmin == null) {
                Admin admin = new Admin();
                admin.setName("Administrator");
                admin.setEmail("admin@labnex.com");
                admin.setPassword("admin123"); 

                adminService.saveAdmin(admin);

                System.out.println("\n==================================================");
                System.out.println("DEFAULT ADMIN CREATED SUCCESSFULLY");
                System.out.println("==================================================");
                System.out.println("Email:    admin@labnex.com");
                System.out.println("Password: admin123");
                System.out.println("==================================================\n");

            } else { 
                System.out.println("\nAdmin already exists: " + existingAdmin.getEmail() + "\n");
            }

        } catch (Exception e) {
            System.err.println("Error initializing admin data: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
