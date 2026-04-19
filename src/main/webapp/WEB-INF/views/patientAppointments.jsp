<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Appointments - Labnex Diagnostics</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; }
        .page { max-width: 900px; margin: 0 auto; padding: 30px 20px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; }
        .page-header h2 { color: #1a237e; font-size: 26px; }
        .btn-new { padding: 10px 22px; background: #1a237e; color: white; text-decoration: none; border-radius: 8px; font-size: 14px; font-weight: 600; }
        .btn-new:hover { background: #283593; }
        .appt-card { background: white; border-radius: 12px; padding: 22px 25px; margin-bottom: 14px; box-shadow: 0 2px 8px rgba(0,0,0,0.07); display: flex; justify-content: space-between; align-items: flex-start; }
        .appt-card .uid { font-size: 18px; font-weight: bold; color: #1a237e; margin-bottom: 6px; }
        .appt-card .info { color: #666; font-size: 13px; line-height: 1.8; }
        .appt-card .info b { color: #444; }
        .status-pending { color: #ff9800; font-weight: 700; font-size: 14px; }
        .status-approved { color: #2e7d32; font-weight: 700; font-size: 14px; }
        .status-rejected { color: #c62828; font-weight: 700; font-size: 14px; }
        .status-rescheduled { color: #1565c0; font-weight: 700; font-size: 14px; }
        .status-completed { color: #6a1b9a; font-weight: 700; font-size: 14px; }
        .empty-msg { text-align: center; color: #999; padding: 60px; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="page">
        <!-- PAGE HEADER BANNER -->
        <div style="background:linear-gradient(135deg,#4a148c,#7b1fa2); color:white; border-radius:20px; padding:28px 36px; margin-bottom:26px; display:flex; justify-content:space-between; align-items:center;">
            <div>
                <h2 style="font-size:24px; font-weight:700; margin-bottom:5px;">📋 My Appointments</h2>
                <p style="color:#e1bee7; font-size:14px;">View and manage all your booked appointments</p>
            </div>
            <div style="background:rgba(255,255,255,0.15); border:1px solid rgba(255,255,255,0.2); border-radius:12px; padding:8px 20px; font-size:14px; font-weight:600; white-space:nowrap;">📅 Appointment Tracker</div>
        </div>

        <div class="page-header">
            <h2 style="display:none;">My Appointments</h2>
            <a href="${pageContext.request.contextPath}/appointment/book" class="btn-new">+ Book New</a>
        </div>

        <c:if test="${empty appointments}">
            <div class="empty-msg">
                <p style="font-size:18px;">No appointments yet.</p>
                <a href="${pageContext.request.contextPath}/appointment/book" style="color:#1a237e; font-weight:600;">Book your first appointment →</a>
            </div>
        </c:if>

        <c:forEach var="appt" items="${appointments}">
            <div class="appt-card">
                <div>
                    <div class="uid">${appt.appointmentUid}</div>
                    <div class="info">
                        <b>Package:</b> ${appt.testPackage.packageName}<br>
                        <b>Date:</b> ${appt.appointmentDate}<br>
                        <b>Time:</b> ${appt.timeSlot}<br>
                        <b>Amount:</b> ₹${appt.totalPrice}
                    </div>
                </div>
                <div style="text-align:right;">
                    <c:choose>
                        <c:when test="${appt.status == 'PENDING'}"><span class="status-pending">⏳ PENDING</span></c:when>
                        <c:when test="${appt.status == 'APPROVED'}"><span class="status-approved">✅ APPROVED</span></c:when>
                        <c:when test="${appt.status == 'REJECTED'}"><span class="status-rejected">❌ REJECTED</span></c:when>
                        <c:when test="${appt.status == 'RESCHEDULED'}"><span class="status-rescheduled">🔄 RESCHEDULED</span></c:when>
                        <c:when test="${appt.status == 'COMPLETED'}"><span class="status-completed">🏆 COMPLETED</span></c:when>
                    </c:choose>
                    <br><br>
                    <a href="${pageContext.request.contextPath}/report/view?uid=${appt.appointmentUid}" style="color:#1a237e; font-size:13px; text-decoration:none;">📄 View Reports</a>
                </div>
            </div>
        </c:forEach>
    </div>

</body>
</html>
