<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - Labnex Diagnostics</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box; }
        body { font-family:'Segoe UI',Tahoma,sans-serif; background:#f0f4f8; min-height:100vh; }
        .page { max-width:1100px; margin:0 auto; padding:30px 20px; }
        .top-banner { background:linear-gradient(135deg,#4a148c,#6a1b9a); color:white; border-radius:20px; padding:28px 36px; margin-bottom:26px; display:flex; justify-content:space-between; align-items:center; }
        .top-banner h2 { font-size:24px; font-weight:700; margin-bottom:5px; }
        .top-banner p { color:#e1bee7; font-size:14px; }
        .admin-badge { background:rgba(255,255,255,0.15); border:1px solid rgba(255,255,255,0.2); border-radius:12px; padding:8px 20px; font-size:14px; font-weight:600; }
        .stats { display:grid; grid-template-columns:repeat(5,1fr); gap:14px; margin-bottom:26px; }
        .sc { background:white; border-radius:14px; padding:20px 16px; box-shadow:0 2px 10px rgba(0,0,0,0.07); text-align:center; border-top:4px solid; }
        .sc:nth-child(1){border-color:#4a148c;} .sc:nth-child(1) .n{color:#4a148c;}
        .sc:nth-child(2){border-color:#ff9800;} .sc:nth-child(2) .n{color:#ff9800;}
        .sc:nth-child(3){border-color:#4caf50;} .sc:nth-child(3) .n{color:#4caf50;}
        .sc:nth-child(4){border-color:#6a1b9a;} .sc:nth-child(4) .n{color:#6a1b9a;}
        .sc:nth-child(5){border-color:#f44336;} .sc:nth-child(5) .n{color:#f44336;}
        .sc .n { font-size:34px; font-weight:800; margin-bottom:5px; }
        .sc .l { color:#888; font-size:12px; font-weight:500; }
        .sec-title { font-size:17px; font-weight:700; color:#1a237e; margin-bottom:14px; }
        .quick { display:grid; grid-template-columns:repeat(auto-fill,minmax(175px,1fr)); gap:14px; margin-bottom:26px; }
        .qcard { background:white; border-radius:14px; padding:22px 16px; box-shadow:0 2px 10px rgba(0,0,0,0.07); text-align:center; text-decoration:none; transition:all 0.2s; border:2px solid transparent; }
        .qcard:hover { transform:translateY(-3px); border-color:#6a1b9a; }
        .qcard .ic { font-size:30px; margin-bottom:8px; }
        .qcard h3 { color:#4a148c; font-size:14px; font-weight:600; margin-bottom:4px; }
        .qcard p { color:#888; font-size:12px; }
        .info-grid { display:grid; grid-template-columns:1fr 1fr; gap:18px; }
        .info-card { background:white; border-radius:14px; padding:22px; box-shadow:0 2px 10px rgba(0,0,0,0.07); }
        .info-card h3 { color:#4a148c; font-size:16px; font-weight:600; margin-bottom:14px; padding-bottom:10px; border-bottom:1px solid #f0f0f0; }
        .irow { display:flex; justify-content:space-between; align-items:center; padding:10px 0; border-bottom:1px solid #f8f8f8; font-size:14px; }
        .irow:last-child { border:none; }
        .irow .lbl { color:#666; }
        .irow .val { font-weight:600; color:#333; }
        @media(max-width:768px){.stats{grid-template-columns:repeat(2,1fr);} .info-grid{grid-template-columns:1fr;}}
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="page">

        <div class="top-banner">
            <div>
                <h2>👨‍💼 Admin Dashboard</h2>
                <p>Welcome, ${adminName} — manage your diagnostic centre</p>
            </div>
            <div class="admin-badge">🔐 Admin Access</div>
        </div>

        <!-- STATS -->
        <div class="stats">
            <div class="sc"><div class="n">${totalAppointments}</div><div class="l">Total Appointments</div></div>
            <div class="sc"><div class="n">${pendingAppointments}</div><div class="l">Pending Approvals</div></div>
            <div class="sc"><div class="n">${totalPatients}</div><div class="l">Registered Patients</div></div>
            <div class="sc"><div class="n">${totalPackages}</div><div class="l">Test Packages</div></div>
            <div class="sc"><div class="n">${totalTests}</div><div class="l">Diagnostic Tests</div></div>
        </div>

        <!-- QUICK ACTIONS -->
        <p class="sec-title">Manage</p>
        <div class="quick">
            <a href="${pageContext.request.contextPath}/admin/appointments" class="qcard"><div class="ic">📅</div><h3>Appointments</h3><p>Approve / reject / reschedule</p></a>
            <a href="${pageContext.request.contextPath}/admin/reports"      class="qcard"><div class="ic">📄</div><h3>Reports</h3><p>Upload patient reports</p></a>
            <a href="${pageContext.request.contextPath}/admin/patients"     class="qcard"><div class="ic">👥</div><h3>Patients</h3><p>View all patients</p></a>
            <a href="${pageContext.request.contextPath}/admin/tests"        class="qcard"><div class="ic">🧪</div><h3>Tests</h3><p>Add, edit, delete</p></a>
            <a href="${pageContext.request.contextPath}/admin/packages"     class="qcard"><div class="ic">📦</div><h3>Packages</h3><p>Manage test bundles</p></a>
        </div>

        <!-- INFO CARDS -->
        <div class="info-grid">
            <div class="info-card">
                <h3>📊 Summary</h3>
                <div class="irow"><span class="lbl">Total Appointments</span><span class="val">${totalAppointments}</span></div>
                <div class="irow"><span class="lbl">Pending Approvals</span><span class="val" style="color:#ff9800;">${pendingAppointments}</span></div>
                <div class="irow"><span class="lbl">Registered Patients</span><span class="val">${totalPatients}</span></div>
                <div class="irow"><span class="lbl">Active Test Packages</span><span class="val">${totalPackages}</span></div>
                <div class="irow"><span class="lbl">Diagnostic Tests</span><span class="val">${totalTests}</span></div>
            </div>
        </div>

    </div>
</body>
</html>
