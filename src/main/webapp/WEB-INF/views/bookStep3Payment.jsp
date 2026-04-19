<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Payment - Labnex Diagnostics</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; }
        .page { max-width: 580px; margin: 0 auto; padding: 30px 20px; }
        .progress { display: flex; justify-content: center; align-items: center; margin-bottom: 35px; }
        .step { width: 40px; height: 40px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 16px; color: white; }
        .step.active { background: #1a237e; }
        .step.done { background: #2e7d32; }
        .step.pending { background: #ccc; }
        .step-line { width: 60px; height: 4px; background: #e0e0e0; }
        .step-line.done { background: #2e7d32; }
        .card { background: white; border-radius: 16px; padding: 32px; box-shadow: 0 4px 16px rgba(0,0,0,0.1); }
        .card h2 { color: #1a237e; font-size: 22px; margin-bottom: 20px; text-align: center; }
        .summary { border: 2px solid #e0e0e0; border-radius: 12px; overflow: hidden; margin-bottom: 22px; }
        .summary-row { display: flex; justify-content: space-between; padding: 13px 18px; border-bottom: 1px solid #f0f0f0; }
        .summary-row:last-child { border-bottom: none; }
        .summary-row .label { color: #666; font-size: 14px; }
        .summary-row .value { color: #333; font-size: 14px; font-weight: 600; }
        .summary-row.total { background: #f8fafb; }
        .summary-row.total .label { font-weight: bold; color: #1a237e; font-size: 16px; }
        .summary-row.total .value { color: #2e7d32; font-size: 22px; font-weight: bold; }
        .payment-note { background: #fff3e0; border-radius: 10px; padding: 14px 18px; margin-bottom: 20px; }
        .payment-note p { color: #e65100; font-size: 13px; line-height: 1.5; }
        .btn { width: 100%; padding: 15px; background: linear-gradient(135deg, #2e7d32, #388e3c); color: white; border: none; border-radius: 10px; font-size: 18px; font-weight: bold; cursor: pointer; transition: transform 0.2s; }
        .btn:hover { transform: scale(1.02); }
        .back-link { display: block; text-align: center; margin-top: 14px; color: #888; font-size: 13px; text-decoration: none; }
        .back-link:hover { color: #1a237e; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="page">

        <!-- PAGE HEADER BANNER -->
        <div style="background:linear-gradient(135deg,#4a148c,#7b1fa2); color:white; border-radius:20px; padding:28px 36px; margin-bottom:26px; display:flex; justify-content:space-between; align-items:center;">
            <div>
                <h2 style="font-size:24px; font-weight:700; margin-bottom:5px;">💳 Payment & Confirmation</h2>
                <p style="color:#e1bee7; font-size:14px;">Review your booking details and complete payment</p>
            </div>
            <div style="background:rgba(255,255,255,0.15); border:1px solid rgba(255,255,255,0.2); border-radius:12px; padding:8px 20px; font-size:14px; font-weight:600; white-space:nowrap;">Step 3 of 4</div>
        </div>

        <!-- PROGRESS BAR -->
        <div class="progress">
            <div class="step done">✓</div>
            <div class="step-line done"></div>
            <div class="step done">✓</div>
            <div class="step-line done"></div>
            <div class="step active">3</div>
            <div class="step-line"></div>
            <div class="step pending">4</div>
        </div>

        <div class="card">
            <h2>💳 Payment Summary</h2>

            <!-- ORDER SUMMARY -->
            <div class="summary">
                <div class="summary-row">
                    <span class="label">Package</span>
                    <span class="value">${selectedPackage.packageName}</span>
                </div>
                <div class="summary-row">
                    <span class="label">Appointment Date</span>
                    <span class="value">${appointmentDate}</span>
                </div>
                <div class="summary-row">
                    <span class="label">Time Slot</span>
                    <span class="value">${timeSlot}</span>
                </div>
                <div class="summary-row total">
                    <span class="label">Total Amount</span>
                    <span class="value">₹${amount}</span>
                </div>
            </div>

            <!-- PAYMENT NOTE -->
            <div class="payment-note">
                <p>� <b>Payment Method:</b> Please pay the amount at the counter when you visit for your appointment. Your booking will be confirmed once payment is received.</p>
            </div>

            <!-- PAY ON COUNTER FORM -->
            <form action="${pageContext.request.contextPath}/appointment/book/confirm" method="POST">
                <input type="hidden" name="amount" value="${amount}">
                <input type="hidden" name="paymentMethod" value="COUNTER">
                <button type="submit" class="btn">✓ Confirm Booking - Pay on Counter</button>
            </form>
            <a href="${pageContext.request.contextPath}/appointment/book" class="back-link">← Cancel & Go Back</a>
        </div>
    </div>

</body>
</html>
