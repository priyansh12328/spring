package com.spring.service;

import com.spring.entity.DiagnosticTest;
import java.util.List;

public interface TestService {

    void saveTest(DiagnosticTest test);

    DiagnosticTest findByTestId(int testId);

    List<DiagnosticTest> findAllTests();

    List<DiagnosticTest> findActiveTests();

    List<DiagnosticTest> findTestsByType(DiagnosticTest.TestType testType);

    void updateTest(DiagnosticTest test);

    void deleteTest(int testId);
}
