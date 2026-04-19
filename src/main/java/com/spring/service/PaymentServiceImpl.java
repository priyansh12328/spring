package com.spring.service;

import com.spring.dao.AppointmentDao;
import com.spring.dao.PaymentDao;
import com.spring.entity.Appointment;
import com.spring.entity.Payment;
import com.spring.util.UIDGenerator;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class PaymentServiceImpl implements PaymentService {

    @Autowired
    private PaymentDao paymentDao;

    @Autowired
    private AppointmentDao appointmentDao;

    // ==================== PROCESS PAYMENT (MOCK GATEWAY) ====================
    // In production, replace this with actual Razorpay/Stripe API call
    @Override
    @Transactional
    public Payment processPayment(int appointmentId, double amount) {
        Appointment appointment = appointmentDao.findByAppointmentId(appointmentId);

        if (appointment == null) {
            return null;
        }

        // Generate mock transaction ID
        String transactionId = UIDGenerator.generateTransactionId();

        // Create payment record
        Payment payment = new Payment();
        payment.setAppointment(appointment);
        payment.setAmount(amount);
        payment.setTransactionId(transactionId);

        // MOCK: Simulate payment always succeeds
        // In real integration, call Razorpay/Stripe API and check response
        payment.setPaymentStatus(Payment.PaymentStatus.SUCCESS);

        // Save payment
        paymentDao.savePayment(payment);

        System.out.println("Payment processed: TransactionID=" + transactionId + " | Amount=" + amount + " | Status=SUCCESS");
        return payment;
    }

    @Override
    @Transactional(readOnly = true)
    public Payment findByPaymentId(int paymentId) {
        return paymentDao.findByPaymentId(paymentId);
    }

    @Override
    @Transactional(readOnly = true)
    public Payment findByAppointmentId(int appointmentId) {
        return paymentDao.findByAppointmentId(appointmentId);
    }

    @Override
    @Transactional
    public void updatePayment(Payment payment) {
        paymentDao.updatePayment(payment);
    }
}
