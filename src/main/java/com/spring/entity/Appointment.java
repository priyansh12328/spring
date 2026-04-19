package com.spring.entity;

import jakarta.persistence.*;
import java.time.LocalDate;
import java.time.LocalTime;

@Entity
@Table(name = "appointments")
public class Appointment {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "appointment_id")
    private int appointmentId;

  
    @Column(name = "appointment_uid", unique = true, nullable = false, length = 30)
    private String appointmentUid;

    // Foreign Key to patients
    @ManyToOne
    @JoinColumn(name = "patient_id", nullable = false)
    private Patient patient;

    // Foreign Key to test_packages
    @ManyToOne
    @JoinColumn(name = "package_id", nullable = false)
    private TestPackage testPackage;

    @Column(name = "appointment_date", nullable = false)
    private LocalDate appointmentDate;

    @Column(name = "time_slot", nullable = false)
    private LocalTime timeSlot;

    @Enumerated(EnumType.STRING)
    @Column(name = "status", nullable = false)
    private AppointmentStatus status = AppointmentStatus.PENDING;

    @Column(name = "total_price", nullable = false)
    private double totalPrice;

    // ==================== ENUM ====================
    public enum AppointmentStatus {
        PENDING,
        APPROVED,
        REJECTED,
        RESCHEDULED,
        COMPLETED
    }

    // ==================== CONSTRUCTORS ====================
    public Appointment() {}

    public Appointment(String appointmentUid, Patient patient, TestPackage testPackage,
                       LocalDate appointmentDate, LocalTime timeSlot, double totalPrice) {
        this.appointmentUid = appointmentUid;
        this.patient = patient;
        this.testPackage = testPackage;
        this.appointmentDate = appointmentDate;
        this.timeSlot = timeSlot;
        this.totalPrice = totalPrice;
        this.status = AppointmentStatus.PENDING;
    }

    // ==================== GETTERS & SETTERS ====================
    public int getAppointmentId() {
        return appointmentId;
    }

    public void setAppointmentId(int appointmentId) {
        this.appointmentId = appointmentId;
    }

    public String getAppointmentUid() {
        return appointmentUid;
    }

    public void setAppointmentUid(String appointmentUid) {
        this.appointmentUid = appointmentUid;
    }

    public Patient getPatient() {
        return patient;
    }

    public void setPatient(Patient patient) {
        this.patient = patient;
    }

    public TestPackage getTestPackage() {
        return testPackage;
    }

    public void setTestPackage(TestPackage testPackage) {
        this.testPackage = testPackage;
    }

    public LocalDate getAppointmentDate() {
        return appointmentDate;
    }

    public void setAppointmentDate(LocalDate appointmentDate) {
        this.appointmentDate = appointmentDate;
    }

    public LocalTime getTimeSlot() {
        return timeSlot;
    }

    public void setTimeSlot(LocalTime timeSlot) {
        this.timeSlot = timeSlot;
    }

    public AppointmentStatus getStatus() {
        return status;
    }

    public void setStatus(AppointmentStatus status) {
        this.status = status;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }

    @Override
    public String toString() {
        return "Appointment{appointmentId=" + appointmentId + ", uid='" + appointmentUid
                + "', date=" + appointmentDate + ", status=" + status + "}";
    }
}
