<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Booking Confirmed! - Labnex Diagnostics</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; }
        .page { max-width: 600px; margin: 0 auto; padding: 50px 20px; }
        .progress { display: flex; justify-content: center; align-items: center; margin-bottom: 40px; }
        .step { width: 40px; height: 40px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 16px; color: white; background: #2e7d32; }
        .step-line { width: 60px; height: 4px; background: #2e7d32; }
        .success-icon { text-align: center; font-size: 70px; margin-bottom: 15px; }
        .card { background: white; border-radius: 18px; padding: 38px; box-shadow: 0 6px 20px rgba(0,0,0,0.1); text-align: center; }
        .card h2 { color: #2e7d32; font-size: 26px; margin-bottom: 8px; }
        .card .subtitle { color: #888; font-size: 14px; margin-bottom: 25px; }
        .uid-box { background: linear-gradient(135deg, #1a237e, #283593); color: white; border-radius: 12px; padding: 18px 24px; margin: 22px 0; position: relative; }
        .uid-box .label { font-size: 12px; color: #90caf9; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 4px; }
        .uid-box .uid { font-size: 24px; font-weight: bold; letter-spacing: 2px; margin-bottom: 10px; }
        .copy-btn { background: rgba(255,255,255,0.18); border: 1px solid rgba(255,255,255,0.3); color: white; padding: 7px 18px; border-radius: 20px; font-size: 13px; font-weight: 600; cursor: pointer; transition: all 0.2s; display: inline-flex; align-items: center; gap: 6px; font-family: inherit; }
        .copy-btn:hover { background: rgba(255,255,255,0.28); }
        .copy-btn.copied { background: rgba(76,175,80,0.3); border-color: rgba(76,175,80,0.5); }
        .details { border: 2px solid #e8eaf6; border-radius: 12px; overflow: hidden; margin: 22px 0; text-align: left; }
        .detail-row { display: flex; justify-content: space-between; padding: 12px 18px; border-bottom: 1px solid #f0f0f0; }
        .detail-row:last-child { border-bottom: none; }
        .detail-row .label { color: #888; font-size: 13px; }
        .detail-row .value { color: #333; font-size: 13px; font-weight: 600; }
        .detail-row .value.green { color: #2e7d32; }
        .note { background: #e8f5e9; border-radius: 10px; padding: 16px 20px; margin: 20px 0; text-align: left; }
        .note p { color: #2e7d32; font-size: 13px; line-height: 1.6; }
        .btn { display: inline-block; padding: 12px 30px; background: #1a237e; color: white; text-decoration: none; border-radius: 8px; font-size: 15px; font-weight: bold; margin-top: 10px; }
        .btn:hover { background: #283593; }
        .btn-outline { background: transparent; border: 2px solid #1a237e; color: #1a237e; margin-left: 10px; }
        .btn-outline:hover { background: #e8eaf6; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="page">

        <!-- PROGRESS BAR (all done) -->
        <div class="progress">
            <div class="step">✓</div>
            <div class="step-line"></div>
            <div class="step">✓</div>
            <div class="step-line"></div>
            <div class="step">✓</div>
        </div>

        <div class="card">
            <div class="success-icon">🎉</div>
            <h2>Booking Confirmed!</h2>
            <p class="subtitle">Your appointment has been successfully booked and approved.</p>

            <!-- UNIQUE APPOINTMENT ID -->
            <div class="uid-box">
                <div class="label">Your Appointment ID</div>
                <div class="uid" id="appointmentUid">${appointment.appointmentUid}</div>
                <button class="copy-btn" id="copyBtn" onclick="copyUid()">
                    📋 Copy ID
                </button>
            </div>

            <!-- BOOKING DETAILS -->
            <div class="details">
                <div class="detail-row">
                    <span class="label">Package</span>
                    <span class="value">${appointment.testPackage.packageName}</span>
                </div>
                <div class="detail-row">
                    <span class="label">Date</span>
                    <span class="value">${appointment.appointmentDate}</span>
                </div>
                <div class="detail-row">
                    <span class="label">Time</span>
                    <span class="value">${appointment.timeSlot}</span>
                </div>
                <div class="detail-row">
                    <span class="label">Amount</span>
                    <span class="value green">₹${appointment.totalPrice}</span>
                </div>
                <div class="detail-row">
                    <span class="label">Status</span>
                    <span class="value" style="color:#2e7d32;">✅ APPROVED</span>
                </div>
            </div>

            <!-- NOTE -->
            <div class="note">
                <p>✅ Your appointment is confirmed and ready. Please visit the counter with your Appointment ID.<br>
                   📧 A confirmation email has been sent to your registered email address.<br>
                   🔑 <b>Save your Appointment ID</b> — you will need it at the counter and to access your reports later.</p>
            </div>

            <!-- BUTTONS -->
            <a href="${pageContext.request.contextPath}/patient/dashboard" class="btn">🏠 Go to Dashboard</a>
            <a href="${pageContext.request.contextPath}/patient/myAppointments" class="btn btn-outline">📋 My Appointments</a>

    <script>
        function copyUid() {
            const uid  = document.getElementById('appointmentUid').textContent.trim();
            const btn  = document.getElementById('copyBtn');
            navigator.clipboard.writeText(uid).then(function() {
                btn.textContent = '✅ Copied!';
                btn.classList.add('copied');
                setTimeout(function() {
                    btn.innerHTML = '📋 Copy ID';
                    btn.classList.remove('copied');
                }, 2500);
            }).catch(function() {
                btn.textContent = '📋 ' + uid;
            });
        }
    </script>
        </div>
    </div>

</body>
</html>
