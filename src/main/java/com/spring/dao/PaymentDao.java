package com.spring.dao;

import com.spring.entity.Payment;

public interface PaymentDao {

    void savePayment(Payment payment);

    Payment findByPaymentId(int paymentId);

    Payment findByAppointmentId(int appointmentId);

    Payment findByTransactionId(String transactionId);

    void updatePayment(Payment payment);
}
