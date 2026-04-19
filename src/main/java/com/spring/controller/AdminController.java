package com.spring.controller;

import com.spring.entity.*;
import com.spring.service.*;
import com.spring.util.EmailUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private TestService testService;

    @Autowired
    private PackageService packageService;

    @Autowired
    private AppointmentService appointmentService;

    @Autowired
    private ReportService reportService;

    @Autowired
    private PatientService patientService;

    @Autowired
    private EmailUtil emailUtil;

    private static final String UPLOAD_DIR = "uploads/reports/";

    // ==================== DASHBOARD ====================
    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        if (session.getAttribute("userRole") == null || !session.getAttribute("userRole").equals("ADMIN")) {
            return "redirect:/login";
        }

        List<Appointment> allAppointments = appointmentService.findAllAppointments();
        List<Appointment> pendingAppointments = appointmentService.findByStatus(Appointment.AppointmentStatus.PENDING);
        List<DiagnosticTest> allTests = testService.findAllTests();
        List<TestPackage> allPackages = packageService.findAllPackages();
        List<Patient> allPatients = patientService.findAllPatients();

        model.addAttribute("totalAppointments", allAppointments.size());
        model.addAttribute("pendingAppointments", pendingAppointments.size());
        model.addAttribute("totalTests", allTests.size());
        model.addAttribute("totalPackages", allPackages.size());
        model.addAttribute("totalPatients", allPatients.size());
        model.addAttribute("adminName", session.getAttribute("adminName"));
        return "adminDashboard";
    }

    // ==================== VIEW ALL PATIENTS ====================
    @GetMapping("/patients")
    public String viewAllPatients(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";

        List<Patient> allPatients = patientService.findAllPatients();
        model.addAttribute("patients", allPatients);
        model.addAttribute("totalPatients", allPatients.size());
        return "adminPatients";
    }

    // View patient details
    @GetMapping("/patients/{patientId}")
    public String viewPatientDetails(@PathVariable("patientId") int patientId, HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";

        Patient patient = patientService.findByPatientId(patientId);
        model.addAttribute("patient", patient);
        return "adminPatientDetails";
    }

    // ==================== MANAGE TESTS ====================
    @GetMapping("/tests")
    public String manageTests(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";

        List<DiagnosticTest> tests = testService.findAllTests();
        model.addAttribute("tests", tests);
        model.addAttribute("test", new DiagnosticTest());
        return "adminTests";
    }

    // Add Test
    @PostMapping("/tests/add")
    public String addTest(
            @RequestParam("testName") String testName,
            @RequestParam("testType") String testType,
            @RequestParam("description") String description,
            @RequestParam("price") double price,
            HttpSession session,
            Model model) {

        if (!isAdmin(session)) return "redirect:/login";

        // Validate test name - only letters, spaces, and hyphens allowed
        testName = testName.trim();
        if (!testName.matches("^[a-zA-Z\\s-]+$")) {
            model.addAttribute("errorMessage", " Test name can only contain letters, spaces, and hyphens (no numbers)");
            model.addAttribute("tests", testService.findAllTests());
            model.addAttribute("test", new DiagnosticTest());
            return "adminTests";
        }

        DiagnosticTest test = new DiagnosticTest();
        test.setTestName(testName);
        test.setTestType(DiagnosticTest.TestType.valueOf(testType));
        test.setDescription(description);
        test.setPrice(price);
        test.setActiveStatus(true);

        testService.saveTest(test);
        return "redirect:/admin/tests";
    }

    // Edit Test (show edit form)
    @GetMapping("/tests/edit/{testId}")
    public String editTestForm(@PathVariable int testId, HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";

        DiagnosticTest test = testService.findByTestId(testId);
        model.addAttribute("test", test);
        List<DiagnosticTest> tests = testService.findAllTests();
        model.addAttribute("tests", tests);
        return "adminTests";
    }

    // Update Test
    @PostMapping("/tests/update")
    public String updateTest(
            @RequestParam("testId") int testId,
            @RequestParam("testName") String testName,
            @RequestParam("testType") String testType,
            @RequestParam("description") String description,
            @RequestParam("price") double price,
            @RequestParam(value = "activeStatus", defaultValue = "false") boolean activeStatus,
            HttpSession session,
            Model model) {

        if (!isAdmin(session)) return "redirect:/login";

        // Validate test name - only letters, spaces, and hyphens allowed
        testName = testName.trim();
        if (!testName.matches("^[a-zA-Z\\s-]+$")) {
            model.addAttribute("errorMessage", " Test name can only contain letters, spaces, and hyphens (no numbers)");
            model.addAttribute("tests", testService.findAllTests());
            DiagnosticTest test = testService.findByTestId(testId);
            model.addAttribute("test", test);
            return "adminTests";
        }

        DiagnosticTest test = testService.findByTestId(testId);
        if (test != null) {
            test.setTestName(testName);
            test.setTestType(DiagnosticTest.TestType.valueOf(testType));
            test.setDescription(description);
            test.setPrice(price);
            test.setActiveStatus(activeStatus);
            testService.updateTest(test);
        }
        return "redirect:/admin/tests";
    }

    // Delete Test
    @GetMapping("/tests/delete/{testId}")
    public String deleteTest(@PathVariable int testId, HttpSession session) {
        if (!isAdmin(session)) return "redirect:/login";
        testService.deleteTest(testId);
        return "redirect:/admin/tests";
    }

    // ==================== MANAGE PACKAGES ====================
    @GetMapping("/packages")
    public String managePackages(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";

        List<TestPackage> packages = packageService.findAllPackages();
        List<DiagnosticTest> allTests = testService.findActiveTests();

        model.addAttribute("packages", packages);
        model.addAttribute("allTests", allTests);
        model.addAttribute("testPackage", new TestPackage());
        return "adminPackages";
    }

    // Add Package
    @PostMapping("/packages/add")
    public String addPackage(
            @RequestParam(value = "packageName", required = false) String packageName,
            @RequestParam(value = "description", required = false) String description,
            @RequestParam(value = "price", required = false) String priceStr,
            @RequestParam(value = "testIds", required = false) String[] testIdStrs,
            HttpSession session,
            Model model) {

        if (!isAdmin(session)) return "redirect:/login";

        try {
            // Validate package name
            if (packageName == null || packageName.trim().isEmpty()) {
                model.addAttribute("errorMessage", " Package name is required");
                model.addAttribute("packages", packageService.findAllPackages());
                model.addAttribute("allTests", testService.findActiveTests());
                return "adminPackages";
            }

            // Validate package name - only letters, spaces, and hyphens allowed
            packageName = packageName.trim();
            if (!packageName.matches("^[a-zA-Z\\s-]+$")) {
                model.addAttribute("errorMessage", " Package name can only contain letters, spaces, and hyphens (no numbers)");
                model.addAttribute("packages", packageService.findAllPackages());
                model.addAttribute("allTests", testService.findActiveTests());
                return "adminPackages";
            }

            // Validate and parse price
            double price = 0;
            if (priceStr == null || priceStr.trim().isEmpty()) {
                model.addAttribute("errorMessage", " Package price is required");
                model.addAttribute("packages", packageService.findAllPackages());
                model.addAttribute("allTests", testService.findActiveTests());
                return "adminPackages";
            }

            try {
                price = Double.parseDouble(priceStr);
                if (price <= 0) {
                    model.addAttribute("errorMessage", " Package price must be greater than 0");
                    model.addAttribute("packages", packageService.findAllPackages());
                    model.addAttribute("allTests", testService.findActiveTests());
                    return "adminPackages";
                }
            } catch (NumberFormatException e) {
                model.addAttribute("errorMessage", " Invalid price format");
                model.addAttribute("packages", packageService.findAllPackages());
                model.addAttribute("allTests", testService.findActiveTests());
                return "adminPackages";
            }

            // Create package
            TestPackage testPackage = new TestPackage(packageName.trim(), description != null ? description.trim() : "", price);
            packageService.savePackage(testPackage);

            // Convert String[] testIds to valid integers and link to package
            if (testIdStrs != null && testIdStrs.length > 0) {
                for (String testIdStr : testIdStrs) {
                    if (testIdStr != null && !testIdStr.trim().isEmpty()) {
                        try {
                            int testId = Integer.parseInt(testIdStr.trim());
                            packageService.addTestToPackage(testPackage.getPackageId(), testId);
                        } catch (NumberFormatException ignored) {
                            
                        }
                    }
                }
            }

            System.out.println(" Package created: " + packageName + " (ID: " + testPackage.getPackageId() + ", Price: ₹" + price + ")");
            return "redirect:/admin/packages";

        } catch (Exception e) {
            System.err.println("Error creating package: " + e.getMessage());
            e.printStackTrace();
            model.addAttribute("errorMessage", " Error creating package: " + e.getMessage());
            model.addAttribute("packages", packageService.findAllPackages());
            model.addAttribute("allTests", testService.findActiveTests());
            return "adminPackages";
        }
    }

    
    @GetMapping("/packages/delete/{packageId}")
    public String deletePackage(@PathVariable("packageId") int packageId, HttpSession session) {
        if (!isAdmin(session)) return "redirect:/login";
        
        try {
            TestPackage pkg = packageService.findByPackageId(packageId);
            if (pkg != null) {
                packageService.deletePackage(packageId);
                System.out.println("✓ Package deleted: " + pkg.getPackageName() + " (ID: " + packageId + ")");
            }
        } catch (Exception e) {
            System.err.println("Error deleting package: " + e.getMessage());
            e.printStackTrace();
        }
        
        return "redirect:/admin/packages";
    }

    // Edit Package (show form)
    @GetMapping("/packages/edit/{packageId}")
    public String editPackageForm(@PathVariable("packageId") int packageId, HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";

        TestPackage pkg = packageService.findByPackageId(packageId);
        List<DiagnosticTest> allTests = testService.findActiveTests();
        List<TestPackage> allPackages = packageService.findAllPackages();

        model.addAttribute("editPackage", pkg);
        model.addAttribute("allTests", allTests);
        model.addAttribute("packages", allPackages);
        model.addAttribute("isEdit", true);
        return "adminPackages";
    }

    // Update Package
    @PostMapping("/packages/update")
    public String updatePackage(
            @RequestParam(value = "packageId", required = false) String packageIdStr,
            @RequestParam(value = "packageName", required = false) String packageName,
            @RequestParam(value = "description", required = false) String description,
            @RequestParam(value = "price", required = false) String priceStr,
            @RequestParam(value = "testIds", required = false) String[] testIdStrs,
            HttpSession session,
            Model model) {

        if (!isAdmin(session)) return "redirect:/login";

        try {
            // Parse package ID
            if (packageIdStr == null || packageIdStr.trim().isEmpty()) {
                model.addAttribute("errorMessage", " Package ID is required");
                model.addAttribute("packages", packageService.findAllPackages());
                model.addAttribute("allTests", testService.findActiveTests());
                return "adminPackages";
            }

            int packageId = Integer.parseInt(packageIdStr);
            TestPackage testPackage = packageService.findByPackageId(packageId);
            
            if (testPackage == null) {
                model.addAttribute("errorMessage", " Package not found");
                model.addAttribute("packages", packageService.findAllPackages());
                model.addAttribute("allTests", testService.findActiveTests());
                return "adminPackages";
            }

            // Validate package name
            if (packageName == null || packageName.trim().isEmpty()) {
                model.addAttribute("errorMessage", " Package name is required");
                model.addAttribute("packages", packageService.findAllPackages());
                model.addAttribute("allTests", testService.findActiveTests());
                return "adminPackages";
            }

            // Validate package name - only letters, spaces, and hyphens allowed
            packageName = packageName.trim();
            if (!packageName.matches("^[a-zA-Z\\s-]+$")) {
                model.addAttribute("errorMessage", " Package name can only contain letters, spaces, and hyphens (no numbers)");
                model.addAttribute("packages", packageService.findAllPackages());
                model.addAttribute("allTests", testService.findActiveTests());
                return "adminPackages";
            }

            // Validate and parse price
            double price = 0;
            if (priceStr == null || priceStr.trim().isEmpty()) {
                model.addAttribute("errorMessage", " Package price is required");
                model.addAttribute("packages", packageService.findAllPackages());
                model.addAttribute("allTests", testService.findActiveTests());
                return "adminPackages";
            }

            try {
                price = Double.parseDouble(priceStr);
                if (price <= 0) {
                    model.addAttribute("errorMessage", " Package price must be greater than 0");
                    model.addAttribute("packages", packageService.findAllPackages());
                    model.addAttribute("allTests", testService.findActiveTests());
                    return "adminPackages";
                }
            } catch (NumberFormatException e) {
                model.addAttribute("errorMessage", " Invalid price format");
                model.addAttribute("packages", packageService.findAllPackages());
                model.addAttribute("allTests", testService.findActiveTests());
                return "adminPackages";
            }

            // Update package
            testPackage.setPackageName(packageName.trim());
            testPackage.setDescription(description != null ? description.trim() : "");
            testPackage.setPrice(price);
            packageService.updatePackage(testPackage);

            System.out.println("✓ Package updated: " + packageName + " (ID: " + packageId + ", Price: ₹" + price + ")");
            return "redirect:/admin/packages";

        } catch (Exception e) {
            System.err.println("Error updating package: " + e.getMessage());
            e.printStackTrace();
            model.addAttribute("errorMessage", " Error updating package: " + e.getMessage());
            model.addAttribute("packages", packageService.findAllPackages());
            model.addAttribute("allTests", testService.findActiveTests());
            return "adminPackages";
        }
    }

    // ==================== MANAGE APPOINTMENTS ====================
    @GetMapping("/appointments")
    public String manageAppointments(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";

        List<Appointment> appointments = appointmentService.findAllAppointments();
        model.addAttribute("appointments", appointments);
        return "adminAppointments";
    }

    // ==================== UPLOAD REPORTS ====================
    @GetMapping("/reports")
    public String manageReports(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";

        model.addAttribute("appointmentUid", "");
        model.addAttribute("reports", null);
        return "adminReports";
    }

    // Search reports by Appointment ID
    @PostMapping("/reports/search")
    public String searchReports(
            @RequestParam(value = "appointmentUid", required = false, defaultValue = "") String appointmentUid,
            HttpSession session,
            Model model) {

        if (!isAdmin(session)) return "redirect:/login";

        if (appointmentUid.trim().isEmpty()) {
            model.addAttribute("errorMessage", " Please enter an Appointment ID to search");
            model.addAttribute("appointmentUid", "");
            model.addAttribute("reports", null);
            return "adminReports";
        }

        java.util.List<com.spring.entity.Report> reports = reportService.getReportsByAppointmentUid(appointmentUid);
        model.addAttribute("appointmentUid", appointmentUid);
        model.addAttribute("reports", reports);
        return "adminReports";
    }

    // Upload Report with PDF file support
    @PostMapping("/reports/upload")
    public String uploadReport(
            @RequestParam(value = "appointmentUid", required = false, defaultValue = "") String appointmentUid,
            @RequestParam(value = "reportType", required = false, defaultValue = "") String reportType,
            @RequestParam(value = "filePath", required = false, defaultValue = "") String filePath,
            @RequestParam(value = "pdfFile", required = false) MultipartFile pdfFile,
            HttpServletRequest request,
            HttpSession session,
            Model model) {

        if (!isAdmin(session)) return "redirect:/login";

        // DETAILED DEBUG LOGGING
        System.out.println("\n==================== REPORT UPLOAD REQUEST ====================");
        System.out.println(" Timestamp: " + java.time.LocalDateTime.now());
        System.out.println(" Request received at: /admin/reports/upload");
        System.out.println(" Admin User: " + session.getAttribute("adminName"));
        
        System.out.println("\n--- RAW PARAMETERS FROM FORM ---");
        System.out.println("appointmentUid (raw): [" + appointmentUid + "]");
        System.out.println("appointmentUid length: " + appointmentUid.length());
        System.out.println("appointmentUid bytes: " + java.util.Arrays.toString(appointmentUid.getBytes()));
        
        System.out.println("reportType (raw): [" + reportType + "]");
        System.out.println("reportType length: " + reportType.length());
        
        System.out.println("filePath (raw): [" + filePath + "]");
        System.out.println("filePath length: " + filePath.length());
        
        System.out.println("pdfFile: " + (pdfFile != null ? "Present (size: " + pdfFile.getSize() + " bytes)" : "NULL"));
        
        // Trim input
        appointmentUid = appointmentUid.trim();
        reportType = reportType.trim();
        filePath = filePath == null ? "" : filePath.trim();
        
        System.out.println("\n--- AFTER TRIM ---");
        System.out.println("appointmentUid (trimmed): [" + appointmentUid + "]");
        System.out.println("appointmentUid.isEmpty(): " + appointmentUid.isEmpty());
        System.out.println("reportType (trimmed): [" + reportType + "]");
        System.out.println("filePath (trimmed): [" + filePath + "]");
        System.out.println("===========================================================\n");

        // Validation
        if (appointmentUid.isEmpty()) {
            System.out.println(" VALIDATION FAILED: appointmentUid is empty!");
            System.out.println(" Will return error message to user");
            model.addAttribute("errorMessage", " Appointment ID is required. Please enter a valid Appointment ID (e.g., DIA-2026-APT-697993).");
            model.addAttribute("appointmentUid", "");
            model.addAttribute("reportType", "");
            model.addAttribute("filePath", "");
            model.addAttribute("reports", null);
            return "adminReports";
        }

        if (reportType.isEmpty()) {
            System.out.println(" VALIDATION FAILED: reportType is empty!");
            model.addAttribute("errorMessage", " Report Type is required. Please select a report type.");
            model.addAttribute("appointmentUid", appointmentUid);
            model.addAttribute("reportType", "");
            model.addAttribute("filePath", filePath);
            model.addAttribute("reports", null);
            return "adminReports";
        }

        boolean hasPdfFile = pdfFile != null && !pdfFile.isEmpty();
        boolean hasFilePath = !filePath.isEmpty();

        System.out.println(" File check - hasPdfFile: " + hasPdfFile + ", hasFilePath: " + hasFilePath);

        if (!hasPdfFile && !hasFilePath) {
            System.out.println(" VALIDATION FAILED: No file provided (neither PDF nor filePath)!");
            model.addAttribute("errorMessage", " Please upload a PDF file or provide a file path.");
            model.addAttribute("appointmentUid", appointmentUid);
            model.addAttribute("reportType", reportType);
            model.addAttribute("filePath", filePath);
            model.addAttribute("reports", null);
            return "adminReports";
        }

        System.out.println(" VALIDATION PASSED - Proceeding with report upload");

        try {
            String savedFilePath = filePath;

            // Handle PDF file upload
            if (hasPdfFile && pdfFile != null) {
                // Resolve real server path so files actually get saved
                String webappRoot = request.getServletContext().getRealPath("/");
                String absUploadDir = webappRoot + UPLOAD_DIR;
                File uploadDir = new File(absUploadDir);
                if (!uploadDir.exists()) {
                    uploadDir.mkdirs();
                }

                // Generate safe unique filename
                String origName = pdfFile.getOriginalFilename();
                if (origName == null || origName.isBlank()) origName = "report.pdf";
                String safeName = origName.replaceAll("[^a-zA-Z0-9._-]", "_");
                String fileName = System.currentTimeMillis() + "_" + safeName;
                Path destPath = Paths.get(absUploadDir + fileName);

                // Save file to disk
                Files.write(destPath, pdfFile.getBytes());
                savedFilePath = UPLOAD_DIR + fileName;

                System.out.println("PDF saved: " + savedFilePath);
            }

            // Validate savedFilePath is not empty
            if (savedFilePath.isEmpty()) {
                model.addAttribute("errorMessage", " File path is empty. Please check your input or upload a PDF file.");
                model.addAttribute("appointmentUid", appointmentUid);
                model.addAttribute("reportType", reportType);
                model.addAttribute("filePath", filePath);
                model.addAttribute("reports", null);
                System.out.println(" Validation Error: savedFilePath is empty");
                return "adminReports";
            }

            // Create and save report
            Report report = new Report(appointmentUid, reportType, savedFilePath);
            reportService.uploadReport(report);
            System.out.println(" SUCCESSFULLY saved to database!");
            System.out.println("   Appointment ID: " + appointmentUid);
            System.out.println("   Report Type: " + reportType);
            System.out.println("   File Path: " + savedFilePath);

            // Get appointment details
            Appointment appointment = appointmentService.findByAppointmentUid(appointmentUid);
            if (appointment != null) {
                Patient patient = appointment.getPatient();
                if (patient != null && patient.getUser() != null && patient.getUser().getEmail() != null && !patient.getUser().getEmail().isEmpty()) {
                    // Send report email notification to patient
                    String reportDetails = "<h3>Report Upload Notification</h3>" +
                            "<p>Dear " + patient.getName() + ",</p>" +
                            "<p>Your diagnostic report has been uploaded successfully.</p>" +
                            "<table border='1' cellpadding='10' style='border-collapse: collapse;'>" +
                            "<tr><td style='font-weight: bold;'>Appointment ID</td><td>" + appointmentUid + "</td></tr>" +
                            "<tr><td style='font-weight: bold;'>Report Type</td><td>" + reportType + "</td></tr>" +
                            "<tr><td style='font-weight: bold;'>Upload Date</td><td>" + java.time.LocalDate.now() + "</td></tr>" +
                            "</table>" +
                            "<p>You can download your report from your patient portal.</p>" +
                            "<p>If you have any questions, please contact our support team.</p>";
                    emailUtil.sendReport(patient.getUser().getEmail(), reportDetails);
                    System.out.println(" Report notification email sent to: " + patient.getUser().getEmail());
                } else {
                    System.out.println(" Patient email not available for appointment: " + appointmentUid);
                }
            } else {
                System.out.println(" Appointment not found for UID: " + appointmentUid);
            }

            // Get all reports for this appointment
            java.util.List<Report> reports = reportService.getReportsByAppointmentUid(appointmentUid);

            System.out.println(" Report uploaded successfully for Appointment ID: " + appointmentUid + " | Type: " + reportType);
            model.addAttribute("successMessage", " Report uploaded successfully!");
            model.addAttribute("appointmentUid", appointmentUid);
            model.addAttribute("reportType", reportType);
            model.addAttribute("filePath", filePath);
            model.addAttribute("reports", reports);
            return "adminReports";

        } catch (IOException e) {
            System.err.println(" Error uploading file: " + e.getMessage());
            e.printStackTrace();
            model.addAttribute("errorMessage", " Error uploading report: " + e.getMessage());
            model.addAttribute("appointmentUid", appointmentUid);
            model.addAttribute("reportType", reportType);
            model.addAttribute("filePath", filePath);
            model.addAttribute("reports", null);
            return "adminReports";
        } catch (Exception e) {
            System.err.println(" Unexpected error uploading report: " + e.getMessage());
            e.printStackTrace();
            model.addAttribute("errorMessage", " Unexpected error: " + e.getMessage());
            model.addAttribute("appointmentUid", appointmentUid);
            model.addAttribute("reportType", reportType);
            model.addAttribute("filePath", filePath);
            model.addAttribute("reports", null);
            return "adminReports";
        }
    }

    // ==================== UPDATE APPOINTMENT STATUS ====================
    @PostMapping("/appointments/update-status")
    public String updateAppointmentStatus(
            @RequestParam("appointmentUid") String appointmentUid,
            @RequestParam("status") String status,
            HttpSession session,
            Model model) {
        
        try {
            // Check if admin is logged in
            if (!isAdmin(session)) {
                return "redirect:/login";
            }

            // Trim and validate inputs
            appointmentUid = appointmentUid.trim();
            if (appointmentUid.isEmpty()) {
                return "redirect:/admin/appointments?error=true";
            }

            // Find appointment by UID
            Appointment appointment = appointmentService.findByAppointmentUid(appointmentUid);
            if (appointment == null) {
                return "redirect:/admin/appointments?error=notfound";
            }

            // Update status
            try {
                appointment.setStatus(Appointment.AppointmentStatus.valueOf(status.toUpperCase()));
                appointmentService.updateAppointment(appointment);
                return "redirect:/admin/appointments?success=true";
            } catch (IllegalArgumentException e) {
                return "redirect:/admin/appointments?error=true";
            }

        } catch (Exception e) {
            // Log error but don't show server details to user
            System.err.println(" Error updating appointment status: " + e.getMessage());
            e.printStackTrace();
            return "redirect:/admin/appointments?error=true";
        }
    }

    // ==================== HELPER ====================
    private boolean isAdmin(HttpSession session) {
        return session.getAttribute("userRole") != null && session.getAttribute("userRole").equals("ADMIN");
    }
}
