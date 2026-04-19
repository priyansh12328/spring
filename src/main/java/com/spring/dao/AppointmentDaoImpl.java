package com.spring.dao;

import com.spring.entity.Appointment;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
public class AppointmentDaoImpl implements AppointmentDao {

    @Autowired
    private EntityManager entityManager;

    @Override
    @Transactional
    public void saveAppointment(Appointment appointment) {
        entityManager.persist(appointment);
    }

    @Override
    @Transactional(readOnly = true)
    public Appointment findByAppointmentId(int appointmentId) {
        return entityManager.find(Appointment.class, appointmentId);
    }

    @Override
    @Transactional(readOnly = true)
    public Appointment findByAppointmentUid(String appointmentUid) {
        TypedQuery<Appointment> query = entityManager.createQuery(
                "FROM Appointment a WHERE a.appointmentUid = :uid", Appointment.class);
        query.setParameter("uid", appointmentUid);
        return query.getResultList().stream().findFirst().orElse(null);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Appointment> findByPatientId(int patientId) {
        TypedQuery<Appointment> query = entityManager.createQuery(
                "FROM Appointment a WHERE a.patient.patientId = :patientId ORDER BY a.appointmentDate DESC",
                Appointment.class);
        query.setParameter("patientId", patientId);
        return query.getResultList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<Appointment> findByStatus(Appointment.AppointmentStatus status) {
        TypedQuery<Appointment> query = entityManager.createQuery(
                "FROM Appointment a WHERE a.status = :status ORDER BY a.appointmentDate ASC",
                Appointment.class);
        query.setParameter("status", status);
        return query.getResultList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<Appointment> findAllAppointments() {
        TypedQuery<Appointment> query = entityManager.createQuery(
                "FROM Appointment a ORDER BY a.appointmentDate DESC", Appointment.class);
        return query.getResultList();
    }

    @Override
    @Transactional
    public void updateAppointment(Appointment appointment) {
        entityManager.merge(appointment);
    }

    @Override
    @Transactional
    public void deleteAppointment(int appointmentId) {
        Appointment appointment = entityManager.find(Appointment.class, appointmentId);
        if (appointment != null) {
            entityManager.remove(appointment);
        }
    }
}
