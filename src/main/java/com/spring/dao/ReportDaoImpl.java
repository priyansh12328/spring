package com.spring.dao;

import com.spring.entity.Report;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
public class ReportDaoImpl implements ReportDao {

    @Autowired
    private EntityManager entityManager;

    @Override
    @Transactional
    public void saveReport(Report report) {
        entityManager.persist(report);
    }

    @Override
    @Transactional(readOnly = true)
    public Report findByReportId(int reportId) {
        return entityManager.find(Report.class, reportId);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Report> findByAppointmentUid(String appointmentUid) {
        TypedQuery<Report> query = entityManager.createQuery(
                "FROM Report r WHERE r.appointmentUid = :uid ORDER BY r.uploadedDate DESC", Report.class);
        query.setParameter("uid", appointmentUid);
        return query.getResultList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<Report> findReportsByPatientId(int patientId) {
        // Get reports through appointments belonging to the patient
        TypedQuery<Report> query = entityManager.createQuery(
                "FROM Report r WHERE r.appointmentUid IN (" +
                "  SELECT a.appointmentUid FROM Appointment a WHERE a.patient.patientId = :patientId" +
                ") ORDER BY r.uploadedDate DESC", Report.class);
        query.setParameter("patientId", patientId);
        return query.getResultList();
    }

    @Override
    @Transactional
    public void updateReport(Report report) {
        entityManager.merge(report);
    }

    @Override
    @Transactional
    public void deleteReport(int reportId) {
        Report report = entityManager.find(Report.class, reportId);
        if (report != null) {
            entityManager.remove(report);
        }
    }
}
