package com.spring.dao;

import com.spring.entity.TestPackage;
import com.spring.entity.PackageTest;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
public class PackageDaoImpl implements PackageDao {

    @Autowired
    private EntityManager entityManager;

    @Override
    @Transactional
    public void savePackage(TestPackage testPackage) {
        entityManager.persist(testPackage);
    }

    @Override
    @Transactional(readOnly = true)
    public TestPackage findByPackageId(int packageId) {
        return entityManager.find(TestPackage.class, packageId);
    }

    @Override
    @Transactional(readOnly = true)
    public List<TestPackage> findAllPackages() {
        TypedQuery<TestPackage> query = entityManager.createQuery(
                "FROM TestPackage tp ORDER BY tp.packageName ASC", TestPackage.class);
        return query.getResultList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<TestPackage> findActivePackages() {
        TypedQuery<TestPackage> query = entityManager.createQuery(
                "FROM TestPackage tp WHERE tp.activeStatus = true ORDER BY tp.packageName ASC", TestPackage.class);
        return query.getResultList();
    }

    @Override
    @Transactional
    public void updatePackage(TestPackage testPackage) {
        entityManager.merge(testPackage);
    }

    @Override
    @Transactional
    public void deletePackage(int packageId) {
        TestPackage pkg = entityManager.find(TestPackage.class, packageId);
        if (pkg != null) {
            entityManager.remove(pkg);
        }
    }

    // ==================== PACKAGE_TESTS (Junction Table) ====================

    @Override
    @Transactional
    public void savePackageTest(PackageTest packageTest) {
        entityManager.persist(packageTest);
    }

    @Override
    @Transactional(readOnly = true)
    public List<PackageTest> findPackageTestsByPackageId(int packageId) {
        TypedQuery<PackageTest> query = entityManager.createQuery(
                "FROM PackageTest pt WHERE pt.testPackage.packageId = :packageId", PackageTest.class);
        query.setParameter("packageId", packageId);
        return query.getResultList();
    }

    @Override
    @Transactional
    public void deletePackageTestsByPackageId(int packageId) {
        TypedQuery<PackageTest> query = entityManager.createQuery(
                "FROM PackageTest pt WHERE pt.testPackage.packageId = :packageId", PackageTest.class);
        query.setParameter("packageId", packageId);
        List<PackageTest> packageTests = query.getResultList();
        for (PackageTest pt : packageTests) {
            entityManager.remove(pt);
        }
    }
}
