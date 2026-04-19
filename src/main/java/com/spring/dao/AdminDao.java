package com.spring.dao;

import com.spring.entity.Admin;

public interface AdminDao {

    void saveAdmin(Admin admin);

    Admin findByEmail(String email);

    Admin findById(int adminId);

    void updateAdmin(Admin admin);
}
