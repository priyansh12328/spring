package com.spring.util;

import com.lowagie.text.*;
import com.lowagie.text.pdf.PdfWriter;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

public class PDFUtil {

    public static void generateSimpleInvoice(HttpServletResponse response, String patientName, String uid, double amount) throws IOException {
        Document document = new Document(PageSize.A4);
        PdfWriter.getInstance(document, response.getOutputStream());

        document.open();
        Font fontTitle = FontFactory.getFont(FontFactory.HELVETICA_BOLD);
        fontTitle.setSize(18);

        Paragraph p = new Paragraph("LABNEX DIAGNOSTICS - INVOICE", fontTitle);
        p.setAlignment(Paragraph.ALIGN_CENTER);
        document.add(p);

        document.add(new Paragraph(" ")); // Spacer
        document.add(new Paragraph("Patient Name: " + patientName));
        document.add(new Paragraph("Appointment ID: " + uid));
        document.add(new Paragraph("Total Amount Paid: ₹" + amount));
        document.add(new Paragraph("Status: Confirmed"));
        
    
    }
}