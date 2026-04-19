package com.spring.dao;

import com.spring.entity.Admin;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

@Repository
public class AdminDaoImpl implements AdminDao {

    @Autowired
    private EntityManager entityManager;

    @Override
    @Transactional
    public void saveAdmin(Admin admin) {
        entityManager.persist(admin);
    }

    @Override
    @Transactional(readOnly = true)
    public Admin findByEmail(String email) {
        TypedQuery<Admin> query = entityManager.createQuery(
                "FROM Admin a WHERE a.email = :email", Admin.class);
        query.setParameter("email", email);
        return query.getResultList().stream().findFirst().orElse(null);
    }

    @Override
    @Transactional(readOnly = true)//
    public Admin findById(int adminId) {
        return entityManager.find(Admin.class, adminId);
    }

    @Override
    @Transactional
    public void updateAdmin(Admin admin) {
        entityManager.merge(admin);
    }
}
