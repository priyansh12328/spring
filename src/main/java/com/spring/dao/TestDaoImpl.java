package com.spring.dao;

import com.spring.entity.DiagnosticTest;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
public class TestDaoImpl implements TestDao {

    @Autowired
    private EntityManager entityManager;

    @Override
    @Transactional
    public void saveTest(DiagnosticTest test) {
        entityManager.persist(test);
    }

    @Override
    @Transactional(readOnly = true)
    public DiagnosticTest findByTestId(int testId) {
        return entityManager.find(DiagnosticTest.class, testId);
    }

    @Override
    @Transactional(readOnly = true)
    public List<DiagnosticTest> findAllTests() {
        TypedQuery<DiagnosticTest> query = entityManager.createQuery(
                "FROM DiagnosticTest t ORDER BY t.testName ASC", DiagnosticTest.class);
        return query.getResultList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<DiagnosticTest> findActiveTests() {
        TypedQuery<DiagnosticTest> query = entityManager.createQuery(
                "FROM DiagnosticTest t WHERE t.activeStatus = true ORDER BY t.testName ASC", DiagnosticTest.class);
        return query.getResultList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<DiagnosticTest> findTestsByType(DiagnosticTest.TestType testType) {
        TypedQuery<DiagnosticTest> query = entityManager.createQuery(
                "FROM DiagnosticTest t WHERE t.testType = :type AND t.activeStatus = true", DiagnosticTest.class);
        query.setParameter("type", testType);
        return query.getResultList();
    }

    @Override
    @Transactional
    public void updateTest(DiagnosticTest test) {
        entityManager.merge(test);
    }

    @Override
    @Transactional
    public void deleteTest(int testId) {
        DiagnosticTest test = entityManager.find(DiagnosticTest.class, testId);
        if (test != null) {
            entityManager.remove(test);
        }
    }
}
