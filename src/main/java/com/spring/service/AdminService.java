package com.spring.service;

import com.spring.entity.Admin;

public interface AdminService {

    // Login admin (checks credentials)
    Admin loginAdmin(String email, String password);

    Admin findByEmail(String email);

    Admin findById(int adminId);

    void saveAdmin(Admin admin);
}
