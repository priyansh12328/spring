package com.spring.service;

import com.spring.entity.Appointment;
import java.util.List;

public interface AppointmentService {

    // Create a new appointment (generates UID, sends email)
    Appointment createAppointment(Appointment appointment);

    Appointment findByAppointmentId(int appointmentId);

    Appointment findByAppointmentUid(String appointmentUid);

    List<Appointment> findByPatientId(int patientId);

    List<Appointment> findByStatus(Appointment.AppointmentStatus status);

    List<Appointment> findAllAppointments();

    void updateAppointment(Appointment appointment);
}
