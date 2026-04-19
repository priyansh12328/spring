package com.spring.service;

import com.spring.dao.TestDao;
import com.spring.entity.DiagnosticTest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class TestServiceImpl implements TestService {

    @Autowired
    private TestDao testDao;

    @Override
    @Transactional
    public void saveTest(DiagnosticTest test) {
        testDao.saveTest(test);
    }

    @Override
    @Transactional(readOnly = true)
    public DiagnosticTest findByTestId(int testId) {
        return testDao.findByTestId(testId);
    }

    @Override
    @Transactional(readOnly = true)
    public List<DiagnosticTest> findAllTests() {
        return testDao.findAllTests();
    }

    @Override
    @Transactional(readOnly = true)
    public List<DiagnosticTest> findActiveTests() {
        return testDao.findActiveTests();
    }

    @Override
    @Transactional(readOnly = true)
    public List<DiagnosticTest> findTestsByType(DiagnosticTest.TestType testType) {
        return testDao.findTestsByType(testType);
    }

    @Override
    @Transactional
    public void updateTest(DiagnosticTest test) {
        testDao.updateTest(test);
    }

    @Override
    @Transactional
    public void deleteTest(int testId) {
        testDao.deleteTest(testId);
    }
}
