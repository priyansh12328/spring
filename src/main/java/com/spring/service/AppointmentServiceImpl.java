package com.spring.service;

import com.spring.dao.AppointmentDao;
import com.spring.entity.Appointment;
import com.spring.entity.Patient;
import com.spring.util.EmailUtil;
import com.spring.util.UIDGenerator;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class AppointmentServiceImpl implements AppointmentService {

    @Autowired
    private AppointmentDao appointmentDao;

    @Autowired
    private EmailUtil emailUtil;

    // ==================== CREATE APPOINTMENT ====================
    // Appointment is automatically approved
    @Override
    @Transactional
    public Appointment createAppointment(Appointment appointment) {
        // 1. Generate Unique Appointment ID
        String uid = UIDGenerator.generateAppointmentUid();
        appointment.setAppointmentUid(uid);

        // 2. Set status to APPROVED (no admin approval needed)
        appointment.setStatus(Appointment.AppointmentStatus.APPROVED);

        // 3. Save appointment
        appointmentDao.saveAppointment(appointment);

        // 4. Send booking confirmation email
        Patient patient = appointment.getPatient();
        emailUtil.sendBookingConfirmationEmail(
                patient.getUser().getEmail(),
                patient.getName(),
                appointment.getAppointmentDate().toString(),
                appointment.getTimeSlot().toString(),
                appointment.getTestPackage().getPackageName(),
                appointment.getTotalPrice()
        );

        System.out.println("Appointment created and auto-approved: " + uid);
        return appointment;
    }

    // ==================== FIND METHODS ====================
    @Override
    @Transactional(readOnly = true)
    public Appointment findByAppointmentId(int appointmentId) {
        return appointmentDao.findByAppointmentId(appointmentId);
    }

    @Override
    @Transactional(readOnly = true)
    public Appointment findByAppointmentUid(String appointmentUid) {
        return appointmentDao.findByAppointmentUid(appointmentUid);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Appointment> findByPatientId(int patientId) {
        return appointmentDao.findByPatientId(patientId);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Appointment> findByStatus(Appointment.AppointmentStatus status) {
        return appointmentDao.findByStatus(status);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Appointment> findAllAppointments() {
        return appointmentDao.findAllAppointments();
    }

    // ==================== UPDATE ====================
    @Override
    @Transactional
    public void updateAppointment(Appointment appointment) {
        appointmentDao.updateAppointment(appointment);
    }
}
