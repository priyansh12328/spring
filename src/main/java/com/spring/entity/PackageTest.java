package com.spring.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "package_tests")
public class PackageTest {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private int id;

    // Many PackageTests belong to one TestPackage
    @ManyToOne
    @JoinColumn(name = "package_id", nullable = false)
    private TestPackage testPackage;

    // Many PackageTests point to one DiagnosticTest
    @ManyToOne
    @JoinColumn(name = "test_id", nullable = false)
    private DiagnosticTest diagnosticTest;

    // ==================== CONSTRUCTORS ====================
    public PackageTest() {}

    public PackageTest(TestPackage testPackage, DiagnosticTest diagnosticTest) {
        this.testPackage = testPackage;
        this.diagnosticTest = diagnosticTest;
    }

    // ==================== GETTERS & SETTERS ====================
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public TestPackage getTestPackage() {
        return testPackage;
    }

    public void setTestPackage(TestPackage testPackage) {
        this.testPackage = testPackage;
    }

    public DiagnosticTest getDiagnosticTest() {
        return diagnosticTest;
    }

    public void setDiagnosticTest(DiagnosticTest diagnosticTest) {
        this.diagnosticTest = diagnosticTest;
    }

    @Override
    public String toString() {
        return "PackageTest{id=" + id + ", packageId=" + testPackage.getPackageId() + ", testId=" + diagnosticTest.getTestId() + "}";
    }
}
