package com.spring.entity;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "reports")
public class Report {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "report_id")
    private int reportId;

    // Reports are accessed ONLY via this UID — no direct patient lookup
    @Column(name = "appointment_uid", nullable = false, length = 30)
    private String appointmentUid;

    // Type of report: MRI, CT_SCAN, X_RAY, SONOGRAPHY, BLOOD, ECG etc.
    @Column(name = "report_type", nullable = false, length = 50)
    private String reportType;

    // File path where uploaded PDF/Image is stored on server
    @Column(name = "file_path", nullable = false, length = 500)
    private String filePath;

    @Column(name = "uploaded_date", nullable = false)
    private LocalDate uploadedDate;

    // ==================== CONSTRUCTORS ====================
    public Report() {
        this.uploadedDate = LocalDate.now();
    }

    public Report(String appointmentUid, String reportType, String filePath) {
        this.appointmentUid = appointmentUid;
        this.reportType = reportType;
        this.filePath = filePath;
        this.uploadedDate = LocalDate.now();
    }

    // ==================== GETTERS & SETTERS ====================
    public int getReportId() {
        return reportId;
    }

    public void setReportId(int reportId) {
        this.reportId = reportId;
    }

    public String getAppointmentUid() {
        return appointmentUid;
    }

    public void setAppointmentUid(String appointmentUid) {
        this.appointmentUid = appointmentUid;
    }

    public String getReportType() {
        return reportType;
    }

    public void setReportType(String reportType) {
        this.reportType = reportType;
    }

    public String getFilePath() {
        return filePath;
    }

    public void setFilePath(String filePath) {
        this.filePath = filePath;
    }

    public LocalDate getUploadedDate() {
        return uploadedDate;
    }

    public void setUploadedDate(LocalDate uploadedDate) {
        this.uploadedDate = uploadedDate;
    }

    @Override
    public String toString() {
        return "Report{reportId=" + reportId + ", uid='" + appointmentUid
                + "', type='" + reportType + "', uploaded=" + uploadedDate + "}";
    }
}
