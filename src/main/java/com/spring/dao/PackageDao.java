package com.spring.dao;

import com.spring.entity.TestPackage;
import com.spring.entity.PackageTest;
import java.util.List;

public interface PackageDao {

    void savePackage(TestPackage testPackage);

    TestPackage findByPackageId(int packageId);

    List<TestPackage> findAllPackages();

    List<TestPackage> findActivePackages();

    void updatePackage(TestPackage testPackage);

    void deletePackage(int packageId);

    void savePackageTest(PackageTest packageTest);

    List<PackageTest> findPackageTestsByPackageId(int packageId);

    void deletePackageTestsByPackageId(int packageId);
}
