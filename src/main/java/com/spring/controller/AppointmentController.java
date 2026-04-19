package com.spring.controller;

import com.spring.entity.*;
import com.spring.service.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpSession;

import java.time.LocalDate;
import java.time.LocalTime;

@Controller
@RequestMapping("/appointment")
public class AppointmentController {

    @Autowired
    private PackageService packageService;

    @Autowired
    private PatientService patientService;

    @Autowired
    private AppointmentService appointmentService;

    // ==================== STEP 1: SELECT PACKAGE ====================
    @GetMapping("/book")
    public String bookAppointment(HttpSession session, Model model) {
        if (!isPatient(session)) return "redirect:/login";

        java.util.List<TestPackage> packages = packageService.findActivePackages();
        model.addAttribute("packages", packages);
        return "bookStep1";
    }

    // ==================== STEP 2: CHOOSE DATE & TIME ====================
    @GetMapping("/book/dateTime/{packageId}")
    public String chooseDateTimePage(@PathVariable int packageId, HttpSession session, Model model) {
        if (!isPatient(session)) return "redirect:/login";

        TestPackage selectedPackage = packageService.findByPackageId(packageId);
        model.addAttribute("selectedPackage", selectedPackage);

        // Store selected package in session for later use
        session.setAttribute("selectedPackageId", packageId);

        return "bookStep2";
    }

    // ==================== STEP 3: DIRECT CONFIRMATION & CREATE APPOINTMENT ====================
    // Skip payment step - directly create appointment after selecting date & time
    @PostMapping("/book/confirm")
    public String confirmBooking(
            @RequestParam("packageId") int packageId,
            @RequestParam("appointmentDate") String appointmentDate,
            @RequestParam("timeSlot") String timeSlot,
            HttpSession session,
            Model model) {
        
        if (!isPatient(session)) return "redirect:/login";

        // Prevent duplicate bookings with double-submit protection
        String bookingInProgress = (String) session.getAttribute("bookingInProgress");
        if ("true".equals(bookingInProgress)) {
            model.addAttribute("error", "Booking is already in progress. Please wait...");
            return "bookingSuccess";
        }

        session.setAttribute("bookingInProgress", "true");

        try {
            int patientId = (int) session.getAttribute("patientId");
            Patient patient = patientService.findByPatientId(patientId);
            TestPackage testPackage = packageService.findByPackageId(packageId);

            // Create Appointment (auto-approved, UID will be set)
            Appointment appointment = new Appointment();
            appointment.setPatient(patient);
            appointment.setTestPackage(testPackage);
            appointment.setAppointmentDate(LocalDate.parse(appointmentDate));
            appointment.setTimeSlot(LocalTime.parse(timeSlot));
            appointment.setTotalPrice(testPackage.getPrice());

            Appointment savedAppointment = appointmentService.createAppointment(appointment);

            session.removeAttribute("bookingInProgress");

            model.addAttribute("appointment", savedAppointment);
            return "bookingSuccess";
        } catch (Exception e) {
            session.removeAttribute("bookingInProgress");
            model.addAttribute("error", "Booking failed: " + e.getMessage());
            return "bookStep2";
        }
    }

    // ==================== HELPER ====================
    private boolean isPatient(HttpSession session) {
        return session.getAttribute("userRole") != null && session.getAttribute("userRole").equals("PATIENT");
    }
}
