package com.spring.service;

import com.spring.entity.Report;
import java.util.List;

public interface ReportService {

    // Upload a report (admin only)
    void uploadReport(Report report);

    // Access reports ONLY by Appointment UID
    List<Report> getReportsByAppointmentUid(String appointmentUid);

    // Get all reports for a patient
    List<Report> getReportsByPatientId(int patientId);

    Report findByReportId(int reportId);

    void deleteReport(int reportId);
}
