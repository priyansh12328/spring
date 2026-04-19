package com.spring.service;

import com.spring.dao.PackageDao;
import com.spring.dao.TestDao;
import com.spring.entity.DiagnosticTest;
import com.spring.entity.PackageTest;
import com.spring.entity.TestPackage;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class PackageServiceImpl implements PackageService {

    @Autowired
    private PackageDao packageDao;

    @Autowired
    private TestDao testDao;

    @Override
    @Transactional
    public void savePackage(TestPackage testPackage) {
        packageDao.savePackage(testPackage);
    }

    @Override
    @Transactional(readOnly = true)
    public TestPackage findByPackageId(int packageId) {
        return packageDao.findByPackageId(packageId);
    }

    @Override
    @Transactional(readOnly = true)
    public List<TestPackage> findAllPackages() {
        return packageDao.findAllPackages();
    }

    @Override
    @Transactional(readOnly = true)
    public List<TestPackage> findActivePackages() {
        return packageDao.findActivePackages();
    }

    @Override
    @Transactional
    public void updatePackage(TestPackage testPackage) {
        packageDao.updatePackage(testPackage);
    }

    @Override
    @Transactional
    public void deletePackage(int packageId) {
        // First remove all tests from package, then delete the package
        packageDao.deletePackageTestsByPackageId(packageId);
        packageDao.deletePackage(packageId);
    }

    // ==================== ADD TEST TO PACKAGE ====================
    @Override
    @Transactional
    public void addTestToPackage(int packageId, int testId) {
        TestPackage testPackage = packageDao.findByPackageId(packageId);
        DiagnosticTest diagnosticTest = testDao.findByTestId(testId);

        if (testPackage != null && diagnosticTest != null) {
            PackageTest packageTest = new PackageTest(testPackage, diagnosticTest);
            packageDao.savePackageTest(packageTest);
        }
    }

    // ==================== GET TESTS IN PACKAGE ====================
    @Override
    @Transactional(readOnly = true)
    public List<PackageTest> getTestsInPackage(int packageId) {
        return packageDao.findPackageTestsByPackageId(packageId);
    }

    // ==================== REMOVE ALL TESTS FROM PACKAGE ====================
    @Override
    @Transactional
    public void removeAllTestsFromPackage(int packageId) {
        packageDao.deletePackageTestsByPackageId(packageId);
    }
}


