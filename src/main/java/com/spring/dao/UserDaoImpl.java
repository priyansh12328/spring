package com.spring.dao;

import com.spring.entity.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

@Repository
public class UserDaoImpl implements UserDao {

    @Autowired
    private EntityManager entityManager;

    @Override
    @Transactional
    public void saveUser(User user) {
        entityManager.persist(user);
    }

    @Override
    @Transactional(readOnly = true)
    public User findByEmail(String email) {
        TypedQuery<User> query = entityManager.createQuery(
                "FROM User u WHERE u.email = :email", User.class);
        query.setParameter("email", email);
        return query.getResultList().stream().findFirst().orElse(null);
    }

    @Override
    @Transactional(readOnly = true)
    public User findById(int userId) {
        return entityManager.find(User.class, userId);
    }

    @Override
    @Transactional(readOnly = true)
    public User findByVerificationToken(String token) {
        TypedQuery<User> query = entityManager.createQuery(
                "FROM User u WHERE u.verificationToken = :token", User.class);
        query.setParameter("token", token);
        return query.getResultList().stream().findFirst().orElse(null);
    }

    @Override
    @Transactional
    public void updateUser(User user) {
        entityManager.merge(user);
    }

    @Override
    @Transactional
    public void deleteUser(int userId) {
        User user = entityManager.find(User.class, userId);
        if (user != null) {
            entityManager.remove(user);
        }
    }
}
