package com.spring.util;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Component;

import jakarta.mail.MessagingException;
import jakarta.mail.internet.MimeMessage;

@Component
public class EmailUtil {

    @Autowired
    private JavaMailSender mailSender;

    // ==================== SEND VERIFICATION EMAIL ====================
    public void sendVerificationEmail(String recipientEmail, String verificationToken) {
        try {
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true);

            String fromEmail = System.getenv("MAIL_FROM_EMAIL");
            helper.setFrom(fromEmail != null ? fromEmail : "labnexdiagnostic@gmail.com");
            helper.setTo(recipientEmail);
            helper.setSubject("Your Verification Code - LabNex Diagnostics");

            String emailBody = "<html><body style='font-family: Arial, sans-serif; color: #333;'>" +
                    "<div style='max-width: 600px; margin: 0 auto; padding: 20px;'>" +
                    "<h2 style='color: #667eea; text-align: center;'>Welcome to LabNex Diagnostics</h2>" +
                    "<p style='font-size: 16px; line-height: 1.6;'>Your email verification code is:</p>" +
                    "<div style='background: #f0f0f0; border: 2px solid #667eea; border-radius: 8px; " +
                    "padding: 20px; text-align: center; margin: 20px 0;'>" +
                    "<h1 style='font-size: 36px; font-weight: bold; color: #667eea; letter-spacing: 2px; " +
                    "margin: 0;'>" + verificationToken + "</h1>" +
                    "<p style='font-size: 12px; color: #999; margin-top: 10px;'>Valid for 30 minutes</p>" +
                    "</div>" +
                    "<p style='font-size: 14px; color: #666;'><strong>Instructions:</strong></p>" +
                    "<ol style='font-size: 14px; color: #666; line-height: 1.8;'>" +
                    "<li>Copy the 6-digit code above</li>" +
                    "<li>Go back to the verification page</li>" +
                    "<li>Paste the code and click Verify</li>" +
                    "</ol>" +
                    "<p style='font-size: 12px; color: #999; margin-top: 20px;'>" +
                    "If you did not create this account, please ignore this email." +
                    "</p>" +
                    "</div>" +
                    "</body></html>";

            helper.setText(emailBody, true);
            mailSender.send(message);

            System.out.println("✓ Verification email sent to: " + recipientEmail + " with code: " + verificationToken);
        } catch (MessagingException e) {
            System.err.println("Error sending verification email: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // ==================== SEND PASSWORD RESET EMAIL ====================
    public void sendPasswordResetEmail(String recipientEmail, String resetToken) {
        try {
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true);

            String fromEmail = System.getenv("MAIL_FROM_EMAIL");
            helper.setFrom(fromEmail != null ? fromEmail : "labnexdiagnostic@gmail.com");
            helper.setTo(recipientEmail);
            helper.setSubject("Password Reset - LabNex Diagnostics");

            String baseUrl = System.getenv("APP_BASE_URL");
            if (baseUrl == null) baseUrl = "http://localhost:8080";
            
            String resetLink = baseUrl + "/reset-password?token=" + resetToken;
            String emailBody = "<html><body>" +
                    "<h2>Password Reset Request</h2>" +
                    "<p>Click the link below to reset your password:</p>" +
                    "<a href='" + resetLink + "'>Reset Password</a>" +
                    "<p>This link will expire in 1 hour.</p>" +
                    "<p>If you did not request a password reset, please ignore this email.</p>" +
                    "</body></html>";

            helper.setText(emailBody, true);
            mailSender.send(message);

            System.out.println("Password reset email sent to: " + recipientEmail);
        } catch (MessagingException e) {
            System.err.println("Error sending password reset email: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // ==================== SEND APPOINTMENT CONFIRMATION ====================
    public void sendAppointmentConfirmation(String recipientEmail, String appointmentDetails) {
        try {
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true);

            String fromEmail = System.getenv("MAIL_FROM_EMAIL");
            helper.setFrom(fromEmail != null ? fromEmail : "labnexdiagnostic@gmail.com");
            helper.setTo(recipientEmail);
            helper.setSubject("Appointment Confirmation - LabNex Diagnostics");

            String emailBody = "<html><body>" +
                    "<h2>Appointment Confirmed</h2>" +
                    "<p>" + appointmentDetails + "</p>" +
                    "<p>Please arrive 10 minutes early on the scheduled date and time.</p>" +
                    "<p>Thank you for choosing LabNex Diagnostics.</p>" +
                    "</body></html>";

            helper.setText(emailBody, true);
            mailSender.send(message);

            System.out.println("Appointment confirmation email sent to: " + recipientEmail);
        } catch (MessagingException e) {
            System.err.println("Error sending appointment confirmation email: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // ==================== SEND REPORT ====================
    public void sendReport(String recipientEmail, String reportDetails) {
        try {
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true);

            String fromEmail = System.getenv("MAIL_FROM_EMAIL");
            helper.setFrom(fromEmail != null ? fromEmail : "labnexdiagnostic@gmail.com");
            helper.setTo(recipientEmail);
            helper.setSubject("Your Lab Report - LabNex Diagnostics");

            String emailBody = "<html><body>" +
                    "<h2>Your Lab Report</h2>" +
                    "<p>" + reportDetails + "</p>" +
                    "<p>For any queries, please contact our support team.</p>" +
                    "<p>Thank you for using LabNex Diagnostics.</p>" +
                    "</body></html>";

            helper.setText(emailBody, true);
            mailSender.send(message);

            System.out.println("Report email sent to: " + recipientEmail);
        } catch (MessagingException e) {
            System.err.println("Error sending report email: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // ==================== SEND BOOKING CONFIRMATION EMAIL ====================
    public void sendBookingConfirmationEmail(String email, String patientName, String appointmentDate, 
                                              String timeSlot, String packageName, double price) {
        try {
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true);

            String fromEmail = System.getenv("MAIL_FROM_EMAIL");
            helper.setFrom(fromEmail != null ? fromEmail : "labnexdiagnostic@gmail.com");
            helper.setTo(email);
            helper.setSubject("Booking Confirmation - LabNex Diagnostics");

            String emailBody = "<html><body>" +
                    "<h2>Booking Confirmation</h2>" +
                    "<p>Dear " + patientName + ",</p>" +
                    "<p>Your appointment has been successfully booked.</p>" +
                    "<table border='1' cellpadding='5'>" +
                    "<tr><td>Date</td><td>" + appointmentDate + "</td></tr>" +
                    "<tr><td>Time</td><td>" + timeSlot + "</td></tr>" +
                    "<tr><td>Package</td><td>" + packageName + "</td></tr>" +
                    "<tr><td>Amount</td><td>Rs. " + price + "</td></tr>" +
                    "</table>" +
                    "<p>Please arrive 10 minutes early on the scheduled date and time.</p>" +
                    "<p>Thank you for choosing LabNex Diagnostics.</p>" +
                    "</body></html>";

            helper.setText(emailBody, true);
            mailSender.send(message);

            System.out.println("Booking confirmation email sent to: " + email);
        } catch (MessagingException e) {
            System.err.println("Error sending booking confirmation email: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // ==================== SEND STATUS UPDATE EMAIL ====================
    public void sendStatusUpdateEmail(String email, String patientName, String appointmentUid, String status) {
        try {
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true);

            String fromEmail = System.getenv("MAIL_FROM_EMAIL");
            helper.setFrom(fromEmail != null ? fromEmail : "labnexdiagnostic@gmail.com");
            helper.setTo(email);
            helper.setSubject("Appointment Status Update - LabNex Diagnostics");

            String statusMessage = "";
            switch(status) {
                case "APPROVED":
                    statusMessage = "Your appointment has been Approved. Please arrive on time.";
                    break;
                case "REJECTED":
                    statusMessage = "Your appointment has been Rejected. Please contact us for more details.";
                    break;
                case "RESCHEDULED":
                    statusMessage = "Your appointment has been Rescheduled. Please check your portal for new timing.";
                    break;
                default:
                    statusMessage = "Your appointment status: " + status;
            }

            String emailBody = "<html><body>" +
                    "<h2>Appointment Status Update</h2>" +
                    "<p>Dear " + patientName + ",</p>" +
                    "<p>" + statusMessage + "</p>" +
                    "<p>Appointment ID: " + appointmentUid + "</p>" +
                    "<p>Thank you for using LabNex Diagnostics.</p>" +
                    "</body></html>";

            helper.setText(emailBody, true);
            mailSender.send(message);

            System.out.println("Status update email sent to: " + email);
        } catch (MessagingException e) {
            System.err.println("Error sending status update email: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // ==================== SEND REPORT UPLOAD NOTIFICATION ====================
    public void sendReportUploadNotification(String patientEmail, String patientName, String appointmentUid, String reportType) {
        try {
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true);

            String fromEmail = System.getenv("MAIL_FROM_EMAIL");
            helper.setFrom(fromEmail != null ? fromEmail : "labnexdiagnostic@gmail.com");
            helper.setTo(patientEmail);
            helper.setSubject("Your Lab Report is Ready - LabNex Diagnostics");

            String emailBody = "<html><body style='font-family: Arial, sans-serif; color: #333;'>" +
                    "<div style='max-width: 600px; margin: 0 auto; padding: 20px;'>" +
                    "<h2 style='color: #667eea; text-align: center;'>Your Lab Report is Ready! 📄</h2>" +
                    "<p style='font-size: 16px; line-height: 1.6;'>Dear " + patientName + ",</p>" +
                    "<p style='font-size: 15px; line-height: 1.6;'>We are pleased to inform you that your lab report has been uploaded successfully.</p>" +
                    "<div style='background: #f0f0f0; border-left: 4px solid #667eea; padding: 15px; margin: 20px 0; border-radius: 4px;'>" +
                    "<p style='margin: 5px 0; font-size: 14px;'><strong>Appointment ID:</strong> " + appointmentUid + "</p>" +
                    "<p style='margin: 5px 0; font-size: 14px;'><strong>Report Type:</strong> " + reportType + "</p>" +
                    "<p style='margin: 5px 0; font-size: 14px;'><strong>Upload Date:</strong> " + new java.util.Date() + "</p>" +
                    "</div>" +
                    "<p style='font-size: 15px; line-height: 1.6;'><strong>Next Steps:</strong></p>" +
                    "<ol style='font-size: 14px; line-height: 1.8; color: #666;'>" +
                    "<li>Log in to your LabNex Diagnostics patient portal</li>" +
                    "<li>Navigate to 'My Reports' section</li>" +
                    "<li>Download and review your report</li>" +
                    "<li>Consult with your doctor for detailed analysis</li>" +
                    "</ol>" +
                    "<p style='font-size: 14px; color: #666;'>" +
                    "If you have any questions or concerns about your report, please don't hesitate to contact our support team.<br>" +
                    "<strong>Support Email:</strong> support@labnexdiagnostics.com<br>" +
                    "<strong>Support Phone:</strong> +92-XXX-XXXXXXX" +
                    "</p>" +
                    "<hr style='border: none; border-top: 1px solid #ddd; margin: 20px 0;'>" +
                    "<p style='font-size: 12px; color: #999; text-align: center;'>" +
                    "Thank you for choosing LabNex Diagnostics. Your health is our priority." +
                    "</p>" +
                    "</div>" +
                    "</body></html>";

            helper.setText(emailBody, true);
            mailSender.send(message);

            System.out.println("✓ Report upload notification sent to: " + patientEmail + " (Appointment: " + appointmentUid + ")");
        } catch (MessagingException e) {
            System.err.println("Error sending report upload notification: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
