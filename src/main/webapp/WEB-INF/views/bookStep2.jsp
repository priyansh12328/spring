<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Book Appointment - Step 2 - Labnex Diagnostics</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; }
        .page { max-width: 600px; margin: 0 auto; padding: 30px 20px; }
        .progress { display: flex; justify-content: center; align-items: center; margin-bottom: 35px; }
        .step { width: 40px; height: 40px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 16px; color: white; }
        .step.active { background: #1a237e; }
        .step.done { background: #2e7d32; }
        .step.pending { background: #ccc; }
        .step-line { width: 60px; height: 4px; background: #e0e0e0; }
        .step-line.done { background: #2e7d32; }
        .card { background: white; border-radius: 16px; padding: 32px; box-shadow: 0 4px 16px rgba(0,0,0,0.1); }
        .card h2 { color: #1a237e; font-size: 22px; margin-bottom: 18px; }
        .selected-pkg { background: #e8eaf6; border-radius: 10px; padding: 14px 18px; margin-bottom: 22px; }
        .selected-pkg p { color: #3949ab; font-size: 14px; }
        .selected-pkg .price { font-size: 20px; font-weight: bold; color: #2e7d32; margin-top: 4px; }
        .form-group { margin-bottom: 18px; }
        .form-group label { display: block; color: #555; font-size: 13px; font-weight: 600; margin-bottom: 6px; }
        .form-group input { width: 100%; padding: 12px 14px; border: 2px solid #e0e0e0; border-radius: 8px; font-size: 15px; outline: none; }
        .form-group input:focus { border-color: #1a237e; }
        .btn { width: 100%; padding: 13px; background: linear-gradient(135deg, #1a237e, #283593); color: white; border: none; border-radius: 8px; font-size: 16px; font-weight: bold; cursor: pointer; }
        .btn:hover { opacity: 0.9; }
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
                <h2 style="font-size:24px; font-weight:700; margin-bottom:5px;">📅 Select Date & Time</h2>
                <p style="color:#e1bee7; font-size:14px;">Choose your preferred appointment date and time slot</p>
            </div>
            <div style="background:rgba(255,255,255,0.15); border:1px solid rgba(255,255,255,0.2); border-radius:12px; padding:8px 20px; font-size:14px; font-weight:600; white-space:nowrap;">Step 2 of 3</div>
        </div>

        <!-- PROGRESS BAR -->
        <div class="progress">
            <div class="step done">✓</div>
            <div class="step-line done"></div>
            <div class="step active">2</div>
            <div class="step-line"></div>
            <div class="step pending">3</div>
        </div>

        <div class="card">
            <h2>📅 Choose Date & Time</h2>

            <!-- SELECTED PACKAGE INFO -->
            <div class="selected-pkg">
                <p><b>Selected Package:</b> ${selectedPackage.packageName}</p>
                <p class="price">₹${selectedPackage.price}</p>
            </div>

            <!-- FORM -->
            <form action="${pageContext.request.contextPath}/appointment/book/confirm" method="POST">
                <input type="hidden" name="packageId" value="${selectedPackage.packageId}">

                <div class="form-group">
                    <label>Appointment Date</label>
                    <input type="date" name="appointmentDate" required>
                </div>

                <div class="form-group">
                    <label>Time Slot</label>
                    <input type="time" name="timeSlot" required>
                </div>

                <button type="submit" class="btn">✅ Confirm Appointment →</button>
            </form>

            <a href="${pageContext.request.contextPath}/appointment/book" class="back-link">← Back to Packages</a>
        </div>
    </div>

    <script>
        // Set minimum date to today
        var today = new Date().toISOString().split('T')[0];
        document.querySelector('input[name="appointmentDate"]').setAttribute('min', today);
    </script>

</body>
</html>
