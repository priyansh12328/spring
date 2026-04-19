<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - Labnex Diagnostics</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box; }
        body { font-family:'Segoe UI',Tahoma,sans-serif; background:#f0f4f8; min-height:100vh; }
        .page { max-width:1050px; margin:0 auto; padding:30px 20px; }
        /* welcome */
        .welcome { background:linear-gradient(135deg,#1a237e,#1565c0); color:white; border-radius:20px; padding:32px 36px; margin-bottom:26px; display:flex; align-items:center; justify-content:space-between; gap:20px; }
        .welcome-text h2 { font-size:26px; font-weight:700; margin-bottom:6px; }
        .welcome-text p { color:#90caf9; font-size:15px; }
        .avatar { width:72px; height:72px; border-radius:50%; background:rgba(255,255,255,0.15); border:3px solid rgba(255,255,255,0.3); display:flex; align-items:center; justify-content:center; font-size:30px; font-weight:700; color:white; flex-shrink:0; overflow:hidden; }
        /* stats */
        .stats { display:grid; grid-template-columns:repeat(3,1fr); gap:16px; margin-bottom:26px; }
        .stat { background:white; border-radius:14px; padding:22px 20px; box-shadow:0 2px 10px rgba(0,0,0,0.07); text-align:center; border-top:4px solid; }
        .stat.t { border-color:#1a237e; } .stat.t .n { color:#1a237e; }
        .stat.p { border-color:#ff9800; } .stat.p .n { color:#ff9800; }
        .stat.a { border-color:#4caf50; } .stat.a .n { color:#4caf50; }
        .stat .n { font-size:38px; font-weight:800; margin-bottom:5px; }
        .stat .l { color:#888; font-size:13px; font-weight:500; }
        /* quick */
        .sec-title { font-size:18px; font-weight:700; color:#1a237e; margin-bottom:14px; }
        .quick { display:grid; grid-template-columns:repeat(auto-fill,minmax(195px,1fr)); gap:14px; margin-bottom:26px; }
        .qcard { background:white; border-radius:14px; padding:22px 18px; box-shadow:0 2px 10px rgba(0,0,0,0.07); text-align:center; text-decoration:none; transition:all 0.22s; border:2px solid transparent; border-bottom: 4px solid transparent; }
        .qcard:hover { transform:translateY(-4px); box-shadow:0 8px 24px rgba(26,35,126,0.13); }
        .qcard.book:hover   { border-color:#1a237e; border-bottom-color:#1a237e; }
        .qcard.pkg:hover    { border-color:#7b1fa2; border-bottom-color:#7b1fa2; }
        .qcard.rep:hover    { border-color:#2e7d32; border-bottom-color:#2e7d32; }
        .qcard.appt:hover   { border-color:#1565c0; border-bottom-color:#1565c0; }
        .qcard .ic { font-size:34px; margin-bottom:10px; }
        .qcard h3 { color:#1a237e; font-size:15px; font-weight:700; margin-bottom:4px; }
        .qcard p { color:#888; font-size:12px; }
        /* appt cards */
        .appt { background:white; border-radius:12px; padding:18px 22px; margin-bottom:12px; box-shadow:0 2px 8px rgba(0,0,0,0.06); display:flex; justify-content:space-between; align-items:flex-start; gap:14px; border-left:4px solid #e0e0e0; }
        .appt.PENDING   { border-left-color:#ff9800; }
        .appt.APPROVED  { border-left-color:#4caf50; }
        .appt.REJECTED  { border-left-color:#f44336; }
        .appt.RESCHEDULED { border-left-color:#2196f3; }
        .appt.COMPLETED { border-left-color:#9c27b0; }
        .appt-uid { font-size:15px; font-weight:700; color:#1a237e; margin-bottom:5px; font-family:monospace; }
        .appt-info { color:#666; font-size:13px; line-height:1.8; }
        .appt-info b { color:#444; }
        .appt-right { text-align:right; display:flex; flex-direction:column; align-items:flex-end; gap:10px; flex-shrink:0; }
        .badge { padding:5px 14px; border-radius:20px; font-size:12px; font-weight:700; }
        .b-PENDING    { background:#fff3e0; color:#e65100; }
        .b-APPROVED   { background:#e8f5e9; color:#1b5e20; }
        .b-REJECTED   { background:#ffebee; color:#b71c1c; }
        .b-RESCHEDULED{ background:#e3f2fd; color:#0d47a1; }
        .b-COMPLETED  { background:#f3e5f5; color:#4a148c; }
        .report-link { color:#1a237e; text-decoration:none; font-size:12px; font-weight:600; background:#e8eaf6; padding:5px 12px; border-radius:16px; }
        .report-link:hover { background:#c5cae9; }
        .empty { text-align:center; padding:50px 20px; background:white; border-radius:14px; }
        .empty .ei { font-size:52px; margin-bottom:14px; }
        .empty p { color:#bbb; font-size:15px; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="page">

        <!-- PAGE HEADER BANNER -->
        <div style="background:linear-gradient(135deg,#4a148c,#7b1fa2); color:white; border-radius:20px; padding:28px 36px; margin-bottom:26px; display:flex; justify-content:space-between; align-items:center;">
            <div>
                <h2 style="font-size:24px; font-weight:700; margin-bottom:5px;">📊 Patient Dashboard</h2>
                <p style="color:#e1bee7; font-size:14px;">Manage your health and track your medical records</p>
            </div>
            <div style="background:rgba(255,255,255,0.15); border:1px solid rgba(255,255,255,0.2); border-radius:12px; padding:8px 20px; font-size:14px; font-weight:600; white-space:nowrap;">🏥 Your Health Hub</div>
        </div>

        <!-- WELCOME -->
        <div class="welcome">
            <div class="welcome-text">
                <h2>👋 Welcome back, ${patient.name}!</h2>
                <p>Manage your health — book tests, track appointments, access reports.</p>
            </div>
            <div class="avatar">
                ${patient.name.charAt(0)}
                <%--
                  TO SHOW PATIENT PHOTO: place image at images/patients/{patientId}.jpg
                  <img src="${pageContext.request.contextPath}/images/patients/${patient.patientId}.jpg"
                       style="width:100%;height:100%;object-fit:cover;"
                       onerror="this.style.display='none'">
                --%>
            </div>
        </div>

        <!-- STATS -->
        <div class="stats">
            <div class="stat t">
                <div class="n">${totalAppointments}</div>
                <div class="l">Total Appointments</div>
            </div>
            <div class="stat p">
                <c:set var="pc" value="0"/>
                <c:forEach var="a" items="${appointments}">
                    <c:if test="${a.status == 'PENDING'}"><c:set var="pc" value="${pc+1}"/></c:if>
                </c:forEach>
                <div class="n">${pc}</div>
                <div class="l">Pending</div>
            </div>
            <div class="stat a">
                <c:set var="ac" value="0"/>
                <c:forEach var="a" items="${appointments}">
                    <c:if test="${a.status == 'APPROVED'}"><c:set var="ac" value="${ac+1}"/></c:if>
                </c:forEach>
                <div class="n">${ac}</div>
                <div class="l">Approved</div>
            </div>
        </div>

        <!-- QUICK ACTIONS -->
        <p class="sec-title">Quick Actions</p>
        <div class="quick">
            <a href="${pageContext.request.contextPath}/appointment/book"       class="qcard book">
                <div class="ic">📅</div><h3>Book Appointment</h3><p>Schedule a new test</p>
            </a>
            <a href="${pageContext.request.contextPath}/patient/packages"        class="qcard pkg">
                <div class="ic">📦</div><h3>View Packages</h3><p>Browse test bundles</p>
            </a>
            <a href="${pageContext.request.contextPath}/patient/reports"         class="qcard rep">
                <div class="ic">📄</div><h3>My Reports</h3><p>Download via Appointment ID</p>
            </a>
            <a href="${pageContext.request.contextPath}/patient/myAppointments"  class="qcard appt">
                <div class="ic">📋</div><h3>My Appointments</h3><p>Full history</p>
            </a>
        </div>

        <!-- RECENT APPOINTMENTS -->
        <p class="sec-title">Recent Appointments</p>

        <c:if test="${empty appointments}">
            <div class="empty">
                <div class="ei">📋</div>
                <p>No appointments yet.</p>
                <a href="${pageContext.request.contextPath}/appointment/book"
                   style="color:#1a237e;font-weight:600;display:inline-block;margin-top:10px;">
                   Book your first appointment →
                </a>
            </div>
        </c:if>

        <c:forEach var="appt" items="${appointments}">
            <div class="appt ${appt.status}">
                <div>
                    <div class="appt-uid">${appt.appointmentUid}</div>
                    <div class="appt-info">
                        <b>Package:</b> ${appt.testPackage.packageName}<br>
                        <b>Date:</b> ${appt.appointmentDate} &nbsp;&nbsp; <b>Time:</b> ${appt.timeSlot}<br>
                        <b>Amount:</b> ₹${appt.totalPrice}
                    </div>
                </div>
                <div class="appt-right">
                    <span class="badge b-${appt.status}">
                        <c:choose>
                            <c:when test="${appt.status=='PENDING'}">⏳ PENDING</c:when>
                            <c:when test="${appt.status=='APPROVED'}">✅ APPROVED</c:when>
                            <c:when test="${appt.status=='REJECTED'}">❌ REJECTED</c:when>
                            <c:when test="${appt.status=='RESCHEDULED'}">🔄 RESCHEDULED</c:when>
                            <c:when test="${appt.status=='COMPLETED'}">🏆 COMPLETED</c:when>
                            <c:otherwise>${appt.status}</c:otherwise>
                        </c:choose>
                    </span>
                    <a href="${pageContext.request.contextPath}/patient/reports?uid=${appt.appointmentUid}"
                       class="report-link">📄 View Reports</a>
                </div>
            </div>
        </c:forEach>

    </div>
</body>
</html>
