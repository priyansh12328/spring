package com.spring.dao;

import com.spring.entity.Patient;
import java.util.List;

public interface PatientDao {

    void savePatient(Patient patient);

    Patient findByPatientId(int patientId);

    Patient findByUserId(int userId);

    Patient findByEmail(String email);

    List<Patient> findAllPatients();

    void updatePatient(Patient patient);

    void deletePatient(int patientId);
}
