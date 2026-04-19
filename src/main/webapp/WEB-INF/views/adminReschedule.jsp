<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Reschedule - Labnex Diagnostics</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; }
        .page { max-width: 600px; margin: 0 auto; padding: 40px 20px; }
        .card { background: white; border-radius: 16px; padding: 35px; box-shadow: 0 4px 16px rgba(0,0,0,0.1); }
        .card h2 { color: #1a237e; margin-bottom: 20px; font-size: 22px; }
        .info-box { background: #e8eaf6; border-radius: 10px; padding: 16px 20px; margin-bottom: 22px; }
        .info-box p { color: #3949ab; font-size: 13px; line-height: 1.7; }
        .form-group { margin-bottom: 16px; }
        .form-group label { display: block; color: #555; font-size: 13px; font-weight: 600; margin-bottom: 6px; }
        .form-group input { width: 100%; padding: 11px 14px; border: 2px solid #e0e0e0; border-radius: 8px; font-size: 14px; outline: none; }
        .form-group input:focus { border-color: #1a237e; }
        .btn { padding: 12px; background: #1565c0; color: white; border: none; border-radius: 8px; font-size: 15px; font-weight: bold; cursor: pointer; width: 100%; }
        .btn:hover { background: #1976d2; }
        .btn-cancel { background: #999; margin-top: 10px; }
        .btn-cancel:hover { background: #888; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="page">
        <div class="card">
            <h2>🔄 Reschedule Appointment</h2>

            <div class="info-box">
                <p><b>Appointment ID:</b> ${appointment.appointmentUid}<br>
                   <b>Patient:</b> ${appointment.patient.name}<br>
                   <b>Package:</b> ${appointment.testPackage.packageName}<br>
                   <b>Current Date:</b> ${appointment.appointmentDate} | ${appointment.timeSlot}</p>
            </div>

            <form action="${pageContext.request.contextPath}/admin/appointments/reschedule" method="POST">
                <input type="hidden" name="appointmentId" value="${appointment.appointmentId}">

                <div class="form-group">
                    <label>New Date</label>
                    <input type="date" name="appointmentDate" value="${appointment.appointmentDate}" required>
                </div>

                <div class="form-group">
                    <label>New Time Slot</label>
                    <input type="time" name="timeSlot" value="${appointment.timeSlot}" required>
                </div>

                <button type="submit" class="btn">🔄 Reschedule</button>
                <a href="${pageContext.request.contextPath}/admin/appointments" style="display:block;text-align:center;margin-top:14px;color:#888;font-size:13px;text-decoration:none;">← Back to Appointments</a>
            </form>
        </div>
    </div>

</body>
</html>
