package com.spring.dao;

import com.spring.entity.Patient;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
public class PatientDaoImpl implements PatientDao {

    @Autowired
    private EntityManager entityManager;

    @Override
    @Transactional
    public void savePatient(Patient patient) {
        entityManager.persist(patient);
    }

    @Override
    @Transactional(readOnly = true)
    public Patient findByPatientId(int patientId) {
        return entityManager.find(Patient.class, patientId);
    }

    @Override
    @Transactional(readOnly = true)
    public Patient findByUserId(int userId) {
        TypedQuery<Patient> query = entityManager.createQuery(
                "FROM Patient p WHERE p.user.userId = :userId", Patient.class);
        query.setParameter("userId", userId);
        return query.getResultList().stream().findFirst().orElse(null);
    }

    @Override
    @Transactional(readOnly = true)
    public Patient findByEmail(String email) {
        TypedQuery<Patient> query = entityManager.createQuery(
                "FROM Patient p WHERE p.user.email = :email", Patient.class);
        query.setParameter("email", email);
        return query.getResultList().stream().findFirst().orElse(null);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Patient> findAllPatients() {
        TypedQuery<Patient> query = entityManager.createQuery(
                "FROM Patient p ORDER BY p.registeredDate DESC", Patient.class);
        return query.getResultList();
    }

    @Override
    @Transactional
    public void updatePatient(Patient patient) {
        entityManager.merge(patient);
    }

    @Override
    @Transactional
    public void deletePatient(int patientId) {
        Patient patient = entityManager.find(Patient.class, patientId);
        if (patient != null) {
            entityManager.remove(patient);
        }
    }
}
