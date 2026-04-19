package com.spring.service;

import com.spring.dao.ReportDao;
import com.spring.entity.Report;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class ReportServiceImpl implements ReportService {

    @Autowired
    private ReportDao reportDao;

    @Override
    @Transactional
    public void uploadReport(Report report) {
        reportDao.saveReport(report);
        System.out.println("Report uploaded for UID: " + report.getAppointmentUid() + " | Type: " + report.getReportType());
    }

    // KEY METHOD: Reports accessed ONLY via Appointment UID — no patient name/ID lookup
    @Override
    @Transactional(readOnly = true)
    public List<Report> getReportsByAppointmentUid(String appointmentUid) {
        return reportDao.findByAppointmentUid(appointmentUid);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Report> getReportsByPatientId(int patientId) {
        return reportDao.findReportsByPatientId(patientId);
    }

    @Override
    @Transactional(readOnly = true)
    public Report findByReportId(int reportId) {
        return reportDao.findByReportId(reportId);
    }

    @Override
    @Transactional
    public void deleteReport(int reportId) {
        reportDao.deleteReport(reportId);
    }
}
