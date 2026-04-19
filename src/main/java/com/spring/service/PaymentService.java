package com.spring.service;

import com.spring.entity.Payment;

public interface PaymentService {

    // Process payment (mock gateway) — returns Payment with SUCCESS/FAILED status
    Payment processPayment(int appointmentId, double amount);

    Payment findByPaymentId(int paymentId);

    Payment findByAppointmentId(int appointmentId);

    void updatePayment(Payment payment);
}
