<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Payment Receipt - Labnex</title>
    <jsp:include page="header.jsp">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
    <style>
        .invoice-card { border-top: 5px solid var(--primary); }
    </style>
</head>
<body>
    <jsp:include page="navbar.jsp"/>

    <div class="container mt-5 py-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card card-glass invoice-card animate-fade-in">
                    <div class="card-body p-5">
                        
                        <div class="text-center mb-4">
                            <i class="bi bi-check-circle-fill text-success display-1"></i>
                            <h2 class="mt-3 fw-bold text-success">Payment Successful</h2>
                            <p class="text-muted">Transaction Completed Successfully</p>
                        </div>

                        <hr>

                        <div class="d-flex justify-content-between my-2">
                            <span class="text-muted">Payment ID:</span>
                            <span class="fw-bold font-monospace">${payment.transactionId}</span>
                        </div>
                        <div class="d-flex justify-content-between my-2">
                            <span class="text-muted">Appointment ID:</span>
                            <span class="fw-bold text-primary">${payment.appointment.appointmentUid}</span>
                        </div>
                        <div class="d-flex justify-content-between my-2">
                            <span class="text-muted">Date:</span>
                            <span class="fw-bold">${payment.paymentDate.toLocalDate()}</span>
                        </div>
                        
                        <hr>
                        
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <span class="h5 mb-0">Total Amount</span>
                            <span class="h3 mb-0 text-primary">₹${payment.amount}</span>
                        </div>

                        <div class="d-grid gap-2">
                            <a href="${pageContext.request.contextPath}/patient/dashboard" class="btn btn-outline-primary">Go to Dashboard</a>
                            <button onclick="window.print()" class="btn btn-primary-gradient">
                                <i class="bi bi-printer-fill"></i> Print Receipt
                            </button>
                        </div>
                    </div>
                    <div class="card-footer bg-light text-center text-muted small py-3">
                        Need help? Contact support at support@labnex.com
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <jsp:include page="footer.jsp"/>
</body>
</html>