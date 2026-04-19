package com.spring.dao;

import com.spring.entity.Appointment;
import java.util.List;

public interface AppointmentDao {

    void saveAppointment(Appointment appointment);

    Appointment findByAppointmentId(int appointmentId);

    Appointment findByAppointmentUid(String appointmentUid);

    List<Appointment> findByPatientId(int patientId);

    List<Appointment> findByStatus(Appointment.AppointmentStatus status);

    List<Appointment> findAllAppointments();

    void updateAppointment(Appointment appointment);

    void deleteAppointment(int appointmentId);
}
