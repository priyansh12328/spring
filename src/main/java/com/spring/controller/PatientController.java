package com.spring.controller;

import com.spring.entity.Appointment;
import com.spring.entity.Patient;
import com.spring.entity.Report;
import com.spring.entity.TestPackage;
import com.spring.service.AppointmentService;
import com.spring.service.PatientService;
import com.spring.service.ReportService;
import com.spring.service.PackageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpSession;

import java.util.List;

@Controller
@RequestMapping("/patient")
public class PatientController {

    @Autowired
    private PatientService patientService;

    @Autowired
    private PackageService packageService;

    @Autowired
    private AppointmentService appointmentService;

    @Autowired
    private ReportService reportService;

    // ==================== DASHBOARD ====================
    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        if (session.getAttribute("userRole") == null || !session.getAttribute("userRole").equals("PATIENT")) {
            return "redirect:/login";
        }

        int patientId = (int) session.getAttribute("patientId");
        Patient patient = patientService.findByPatientId(patientId);
        List<Appointment> appointments = appointmentService.findByPatientId(patientId);

        model.addAttribute("patient", patient);
        model.addAttribute("appointments", appointments);
        model.addAttribute("totalAppointments", appointments.size());
        return "patientDashboard";
    }

    // ==================== VIEW PACKAGES ====================
    @GetMapping("/packages")
    public String viewPackages(HttpSession session, Model model) {
        if (session.getAttribute("userRole") == null || !session.getAttribute("userRole").equals("PATIENT")) {
            return "redirect:/login";
        }

        List<TestPackage> packages = packageService.findActivePackages();
        model.addAttribute("packages", packages);
        return "patientPackages";
    }

    // ==================== VIEW MY APPOINTMENTS ====================
    @GetMapping("/myAppointments")
    public String myAppointments(HttpSession session, Model model) {
        if (session.getAttribute("userRole") == null || !session.getAttribute("userRole").equals("PATIENT")) {
            return "redirect:/login";
        }

        int patientId = (int) session.getAttribute("patientId");
        List<Appointment> appointments = appointmentService.findByPatientId(patientId);

        model.addAttribute("appointments", appointments);
        return "patientAppointments";
    }

    // ==================== VIEW REPORTS BY UID ====================
    @GetMapping("/reports")
    public String viewReports(HttpSession session, Model model) {
        if (session.getAttribute("userRole") == null || !session.getAttribute("userRole").equals("PATIENT")) {
            return "redirect:/login";
        }

        int patientId = (int) session.getAttribute("patientId");
        
        // Automatically load all reports for this patient
        java.util.List<Report> patientReports = reportService.getReportsByPatientId(patientId);
        List<Appointment> appointments = appointmentService.findByPatientId(patientId);

        model.addAttribute("patientReports", patientReports != null ? patientReports : new java.util.ArrayList<>());
        model.addAttribute("appointments", appointments);
        model.addAttribute("appointmentUid", "");
        model.addAttribute("reports", null);
        model.addAttribute("errorMessage", "");
        model.addAttribute("totalReports", patientReports != null ? patientReports.size() : 0);
        return "patientReports";
    }

    // Reports search by UID (form submission)
    @PostMapping("/reports/search")
    public String searchReports(
            @RequestParam("appointmentUid") String appointmentUid,
            HttpSession session,
            Model model) {

        if (session.getAttribute("userRole") == null || !session.getAttribute("userRole").equals("PATIENT")) {
            return "redirect:/login";
        }

        List<Report> reports = reportService.getReportsByAppointmentUid(appointmentUid);

        model.addAttribute("appointmentUid", appointmentUid);
        model.addAttribute("reports", reports);

        if (reports == null || reports.isEmpty()) {
            model.addAttribute("errorMessage", "No reports found for this Appointment ID. Please check and try again.");
        }

        return "patientReports";
    }
}
