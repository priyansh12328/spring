package com.spring.service;

import com.spring.dao.AdminDao;
import com.spring.entity.Admin;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class AdminServiceImpl implements AdminService {

    @Autowired
    private AdminDao adminDao;

    @Override
    @Transactional(readOnly = true)
    public Admin loginAdmin(String email, String password) {
        Admin admin = adminDao.findByEmail(email);
        if (admin != null && admin.getPassword().equals(password)) {
            return admin;
        }
        return null;
    }

    @Override
    @Transactional(readOnly = true)
    public Admin findByEmail(String email) {
        return adminDao.findByEmail(email);
    }

    @Override
    @Transactional(readOnly = true)
    public Admin findById(int adminId) {
        return adminDao.findById(adminId);
    }

    @Override
    @Transactional
    public void saveAdmin(Admin admin) {
        // Save password as plain text
        adminDao.saveAdmin(admin);
    }
}
