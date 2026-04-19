package com.spring.controller;

import com.spring.entity.Report;
import com.spring.service.ReportService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.util.List;

@Controller
@RequestMapping("/report")
public class ReportController {

    @Autowired
    private ReportService reportService;

    // View reports by Appointment UID
    @GetMapping("/view")
    public String viewReport(@RequestParam("uid") String appointmentUid, Model model) {
        List<Report> reports = reportService.getReportsByAppointmentUid(appointmentUid);
        model.addAttribute("appointmentUid", appointmentUid);
        model.addAttribute("reports", reports);
        if (reports == null || reports.isEmpty()) {
            model.addAttribute("errorMessage", "No reports found for this Appointment ID.");
        }
        return "reportView";
    }

    // Download / inline-view a report file
    @GetMapping("/download/{reportId}")
    public ResponseEntity<byte[]> downloadReport(
            @PathVariable int reportId,
            HttpServletRequest request,
            HttpSession session) throws IOException {

        // Must be logged in
        if (session.getAttribute("userRole") == null) {
            return ResponseEntity.status(302)
                    .header(HttpHeaders.LOCATION, request.getContextPath() + "/login")
                    .build();
        }

        Report report = reportService.findByReportId(reportId);
        if (report == null) {
            return ResponseEntity.notFound().build();
        }

        String filePath = report.getFilePath();

        // Try webapp-relative path first (e.g. "uploads/reports/xxx.pdf")
        String webRoot = request.getServletContext().getRealPath("/");
        File file = new File(webRoot + filePath);

        // Fallback: try absolute path as stored
        if (!file.exists()) {
            file = new File(filePath);
        }

        if (!file.exists()) {
            return ResponseEntity.notFound().build();
        }

        byte[] data = Files.readAllBytes(file.toPath());
        String fileName = file.getName();

        // Content type by extension
        MediaType mediaType = MediaType.APPLICATION_OCTET_STREAM;
        String lower = fileName.toLowerCase();
        if (lower.endsWith(".pdf"))        mediaType = MediaType.APPLICATION_PDF;
        else if (lower.endsWith(".jpg") || lower.endsWith(".jpeg")) mediaType = MediaType.IMAGE_JPEG;
        else if (lower.endsWith(".png"))   mediaType = MediaType.IMAGE_PNG;

        return ResponseEntity.ok()
                .contentType(mediaType)
                .header(HttpHeaders.CONTENT_DISPOSITION, "inline; filename=\"" + fileName + "\"")
                .body(data);
    }
}
