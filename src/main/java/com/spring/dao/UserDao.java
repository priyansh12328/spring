package com.spring.dao;

import com.spring.entity.User;

public interface UserDao {

    void saveUser(User user);

    User findByEmail(String email);

    User findById(int userId);

    User findByVerificationToken(String token);

    void updateUser(User user);

    void deleteUser(int userId);
}
