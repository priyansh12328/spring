package com.spring.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;

@Entity
@Table(name = "tests")
public class DiagnosticTest {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "test_id")
    private int testId;

    @NotBlank(message = "Test name is required")
    @Column(name = "test_name", nullable = false, unique = true, length = 100)
    private String testName;

    @NotNull(message = "Test type is required")
    @Enumerated(EnumType.STRING)
    @Column(name = "test_type", nullable = false)
    private TestType testType;

    @Column(name = "description", length = 500)
    private String description;

    @NotNull(message = "Price is required")
    @DecimalMin(value = "0.0", message = "Price must be positive")
    @Column(name = "price", nullable = false)
    private double price;

    @Column(name = "active_status", nullable = false)
    private boolean activeStatus = true;

    // ==================== ENUM ====================
    public enum TestType {
        BLOOD,      // Blood Test, ECG, Thyroid, Lipid Profile etc.
        IMAGING     // MRI, CT Scan, X-Ray, Sonography etc.
    }

    // ==================== CONSTRUCTORS ====================
    public DiagnosticTest() {}

    public DiagnosticTest(String testName, TestType testType, String description, double price) {
        this.testName = testName;
        this.testType = testType;
        this.description = description;
        this.price = price;
        this.activeStatus = true;
    }

    // ==================== GETTERS & SETTERS ====================
    public int getTestId() {
        return testId;
    }

    public void setTestId(int testId) {
        this.testId = testId;
    }

    public String getTestName() {
        return testName;
    }

    public void setTestName(String testName) {
        this.testName = testName;
    }

    public TestType getTestType() {
        return testType;
    }

    public void setTestType(TestType testType) {
        this.testType = testType;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public boolean isActiveStatus() {
        return activeStatus;
    }

    public void setActiveStatus(boolean activeStatus) {
        this.activeStatus = activeStatus;
    }

    @Override
    public String toString() {
        return "DiagnosticTest{testId=" + testId + ", testName='" + testName + "', type=" + testType + ", price=" + price + "}";
    }
}
