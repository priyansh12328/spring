package com.spring.service;

import com.spring.entity.TestPackage;
import com.spring.entity.PackageTest;
import java.util.List;

public interface PackageService {

    void savePackage(TestPackage testPackage);

    TestPackage findByPackageId(int packageId);

    List<TestPackage> findAllPackages();

    List<TestPackage> findActivePackages();

    void updatePackage(TestPackage testPackage);

    void deletePackage(int packageId);

    // Add a test to a package
    void addTestToPackage(int packageId, int testId);

    // Get all tests in a package
    List<PackageTest> getTestsInPackage(int packageId);

    // Remove all tests from a package (before updating)
    void removeAllTestsFromPackage(int packageId);
}
