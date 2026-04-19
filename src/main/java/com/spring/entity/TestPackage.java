package com.spring.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import org.hibernate.annotations.Fetch;
import org.hibernate.annotations.FetchMode;
import java.util.List;
import java.util.ArrayList;

@Entity
@Table(name = "test_packages")
public class TestPackage {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "package_id")
    private int packageId;

    @NotBlank(message = "Package name is required")
    @Column(name = "package_name", nullable = false, unique = true, length = 100)
    private String packageName;

    @Column(name = "description", length = 500)
    private String description;

    @NotNull(message = "Price is required")
    @DecimalMin(value = "0.0", message = "Price must be positive")
    @Column(name = "price", nullable = false)
    private double price;

    @Column(name = "active_status", nullable = false)
    private boolean activeStatus = true;

    // One package has many PackageTest entries - EAGER LOADING (required for JSP access)
    @OneToMany(mappedBy = "testPackage", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.EAGER)
    private List<PackageTest> packageTests = new ArrayList<>();

    // ==================== CONSTRUCTORS ====================
    public TestPackage() {}

    public TestPackage(String packageName, String description, double price) {
        this.packageName = packageName;
        this.description = description;
        this.price = price;
        this.activeStatus = true;
    }

    // ==================== GETTERS & SETTERS ====================
    public int getPackageId() {
        return packageId;
    }

    public void setPackageId(int packageId) {
        this.packageId = packageId;
    }

    public String getPackageName() {
        return packageName;
    }

    public void setPackageName(String packageName) {
        this.packageName = packageName;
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

    public List<PackageTest> getPackageTests() {
        return packageTests;
    }

    public void setPackageTests(List<PackageTest> packageTests) {
        this.packageTests = packageTests;
    }

    @Override
    public String toString() {
        return "TestPackage{packageId=" + packageId + ", packageName='" + packageName + "', price=" + price + "}";
    }
}
