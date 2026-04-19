<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Reports - Labnex Diagnostics</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; min-height: 100vh; }
        .page { max-width: 900px; margin: 0 auto; padding: 30px 20px; }
        .page-header { margin-bottom: 26px; }
        .page-header h2 { color: #1a237e; font-size: 26px; font-weight: 700; }
        .page-header p { color: #888; font-size: 14px; margin-top: 4px; }
        .info-box { background: #e8eaf6; border-radius: 12px; padding: 16px 20px; margin-bottom: 24px; }
        .info-box p { color: #3949ab; font-size: 13px; line-height: 1.7; }
        .info-box a { color: #1a237e; font-weight: 700; }
        .search-card { background: white; border-radius: 16px; padding: 28px; box-shadow: 0 4px 16px rgba(0,0,0,0.07); margin-bottom: 24px; }
        .search-card label { display: block; color: #444; font-size: 14px; font-weight: 600; margin-bottom: 10px; }
        .search-row { display: flex; gap: 12px; }
        .search-row input { flex: 1; padding: 12px 16px; border: 2px solid #e0e0e0; border-radius: 10px; font-size: 15px; outline: none; background: #fafafa; transition: border-color 0.2s; }
        .search-row input:focus { border-color: #1a237e; background: white; }
        .search-row button { padding: 12px 24px; background: #1a237e; color: white; border: none; border-radius: 10px; font-size: 14px; font-weight: 700; cursor: pointer; white-space: nowrap; }
        .search-row button:hover { background: #283593; }
        .alert-error { background: #fff0f0; border-left: 4px solid #e53935; color: #c62828; padding: 14px 18px; border-radius: 10px; margin-top: 14px; font-size: 14px; }
        .results-header { font-size: 16px; font-weight: 600; color: #1a237e; margin-bottom: 16px; }
        .report-card { background: white; border-radius: 14px; padding: 20px 24px; margin-bottom: 12px; box-shadow: 0 2px 10px rgba(0,0,0,0.07); display: flex; justify-content: space-between; align-items: center; gap: 16px; border-left: 4px solid #1a237e; transition: box-shadow 0.2s; }
        .report-card:hover { box-shadow: 0 6px 20px rgba(0,0,0,0.1); }
        .report-type { font-size: 16px; font-weight: 700; color: #1a237e; margin-bottom: 5px; }
        .report-date { color: #999; font-size: 13px; }
        .report-uid-small { color: #bbb; font-size: 12px; margin-top: 2px; font-family: monospace; }
        .dl-btn { display: inline-flex; align-items: center; gap: 6px; background: linear-gradient(135deg, #1a237e, #283593); color: white; text-decoration: none; padding: 10px 18px; border-radius: 10px; font-size: 13px; font-weight: 700; white-space: nowrap; transition: all 0.2s; }
        .dl-btn:hover { transform: translateY(-1px); opacity: 0.9; }
        .empty-state { text-align: center; padding: 50px 20px; background: white; border-radius: 16px; box-shadow: 0 4px 16px rgba(0,0,0,0.06); }
        .empty-state .icon { font-size: 56px; margin-bottom: 16px; }
        .empty-state p { color: #aaa; font-size: 15px; line-height: 1.7; }
        .stats-box { background: white; border-radius: 14px; padding: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.07); margin-bottom: 24px; }
        .stat-content { display: flex; justify-content: space-around; flex-wrap: wrap; gap: 20px; }
        .stat-item { text-align: center; }
        .stat-number { font-size: 32px; font-weight: 700; color: #1a237e; }
        .stat-label { font-size: 12px; color: #888; text-transform: uppercase; margin-top: 5px; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <!-- BANNER -->
    <div style="width: 100%; height: 280px; background: linear-gradient(135deg, #4a148c 0%, #7b1fa2 100%); overflow: hidden;">
        <img src="${pageContext.request.contextPath}/images/banners/banner-reports.png" alt="Reports Banner" style="width: 100%; height: 100%; object-fit: cover;" onerror="this.style.display='none'; this.parentElement.style.background='linear-gradient(135deg, #4a148c 0%, #7b1fa2 100%)'">
    </div>

    <div class="page">
        <div class="page-header">
            <h2> My Reports</h2>
            <p>View and download all your diagnostic reports</p>
        </div>

        <!-- STATISTICS -->
        <div class="stats-box">
            <div class="stat-content">
                <div class="stat-item">
                    <div class="stat-number">${totalReports}</div>
                    <div class="stat-label">Total Reports</div>
                </div>
                <div class="stat-item">
                    <div class="stat-number">${appointments.size()}</div>
                    <div class="stat-label">Appointments</div>
                </div>
            </div>
        </div>

        <div class="info-box">
            <p>
                 <b>Your Reports:</b> All reports uploaded for your appointments appear below automatically.
                You can also search for specific reports using your Appointment ID.
            </p>
        </div>

        <!-- SEARCH FOR SPECIFIC REPORT -->
        <div class="search-card">
            <label>Search for a Specific Report by Appointment ID (Optional)</label>
            <form action="${pageContext.request.contextPath}/patient/reports/search" method="POST">
                <div class="search-row">
                    <input type="text" name="appointmentUid"
                           value="${not empty appointmentUid ? appointmentUid : ''}"
                           placeholder="DIA-2026-APT-839201">
                    <button type="submit">Find Report</button>
                </div>
            </form>
            <c:if test="${not empty errorMessage}">
                <div class="alert-error">${errorMessage}</div>
            </c:if>
        </div>

        <!-- ALL PATIENT REPORTS -->
        <c:if test="${not empty patientReports && patientReports.size() > 0}">
            <p class="results-header"> ${totalReports} report(s) available</p>
            <c:forEach var="report" items="${patientReports}">
                <div class="report-card">
                    <div>
                        <div class="report-type">${report.reportType}</div>
                        <div class="report-date"> Uploaded: ${report.uploadedDate}</div>
                        <div class="report-uid-small">${report.appointmentUid}</div>
                    </div>
                    <a href="${pageContext.request.contextPath}/report/download/${report.reportId}"
                       class="dl-btn" target="_blank">
                         Download
                    </a>
                </div>
            </c:forEach>
        </c:if>

        <c:if test="${empty patientReports || patientReports.size() == 0}">
            <div class="empty-state">
                <div class="icon"></div>
                <p>No reports found yet.<br>
                Reports will appear here once our staff uploads them for your appointments.</p>
            </div>
        </c:if>

        <!-- SEARCH RESULTS -->
        <c:if test="${not empty appointmentUid && not empty reports}">
            <hr style="margin: 30px 0; border: none; border-top: 1px solid #e0e0e0;">
            <p class="results-header" style="margin-top: 20px;">
                 Search Results for: <span style="font-family:monospace; font-weight:500; color:#555;">${appointmentUid}</span>
            </p>
            <c:forEach var="report" items="${reports}">
                <div class="report-card">
                    <div>
                        <div class="report-type">${report.reportType}</div>
                        <div class="report-date"> Uploaded: ${report.uploadedDate}</div>
                        <div class="report-uid-small">${report.appointmentUid}</div>
                    </div>
                    <a href="${pageContext.request.contextPath}/report/download/${report.reportId}"
                       class="dl-btn" target="_blank">
                         Download
                    </a>
                </div>
            </c:forEach>
        </c:if>
    </div>

</body>
</html>
