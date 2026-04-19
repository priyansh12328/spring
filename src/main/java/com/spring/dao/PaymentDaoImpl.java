package com.spring.dao;

import com.spring.entity.Payment;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

@Repository
public class PaymentDaoImpl implements PaymentDao {

    @Autowired
    private EntityManager entityManager;

    @Override
    @Transactional
    public void savePayment(Payment payment) {
        entityManager.persist(payment);
    }

    @Override
    @Transactional(readOnly = true)
    public Payment findByPaymentId(int paymentId) {
        return entityManager.find(Payment.class, paymentId);
    }

    @Override
    @Transactional(readOnly = true)
    public Payment findByAppointmentId(int appointmentId) {
        TypedQuery<Payment> query = entityManager.createQuery(
                "FROM Payment p WHERE p.appointment.appointmentId = :appointmentId", Payment.class);
        query.setParameter("appointmentId", appointmentId);
        return query.getResultList().stream().findFirst().orElse(null);
    }

    @Override
    @Transactional(readOnly = true)
    public Payment findByTransactionId(String transactionId) {
        TypedQuery<Payment> query = entityManager.createQuery(
                "FROM Payment p WHERE p.transactionId = :transactionId", Payment.class);
        query.setParameter("transactionId", transactionId);
        return query.getResultList().stream().findFirst().orElse(null);
    }

    @Override
    @Transactional
    public void updatePayment(Payment payment) {
        entityManager.merge(payment);
    }
}
