package com.spring.service;

import com.spring.dao.PatientDao;
import com.spring.entity.Patient;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class PatientServiceImpl implements PatientService {

    @Autowired
    private PatientDao patientDao;

    @Override
    @Transactional
    public void savePatient(Patient patient) {
        patientDao.savePatient(patient);
    }

    @Override
    @Transactional(readOnly = true)
    public Patient findByPatientId(int patientId) {
        return patientDao.findByPatientId(patientId);
    }

    @Override
    @Transactional(readOnly = true)
    public Patient findByUserId(int userId) {
        return patientDao.findByUserId(userId);
    }

    @Override
    @Transactional(readOnly = true)
    public Patient findByEmail(String email) {
        return patientDao.findByEmail(email);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Patient> findAllPatients() {
        return patientDao.findAllPatients();
    }

    @Override
    @Transactional
    public void updatePatient(Patient patient) {
        patientDao.updatePatient(patient);
    }

    @Override
    @Transactional
    public void deletePatient(int patientId) {
        patientDao.deletePatient(patientId);
    }
}
