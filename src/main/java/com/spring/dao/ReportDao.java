package com.spring.dao;

import com.spring.entity.Report;
import java.util.List;

public interface ReportDao {

    void saveReport(Report report);

    Report findByReportId(int reportId);

    // KEY METHOD: Reports are accessed ONLY via Appointment UID
    List<Report> findByAppointmentUid(String appointmentUid);

    // Get reports for a patient (through appointments)
    List<Report> findReportsByPatientId(int patientId);

    void updateReport(Report report);

    void deleteReport(int reportId);
}
