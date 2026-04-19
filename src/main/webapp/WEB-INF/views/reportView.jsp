<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Report View - Labnex Diagnostics</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; }
        .page { max-width: 700px; margin: 0 auto; padding: 40px 20px; }
        .card { background: white; border-radius: 16px; padding: 32px; box-shadow: 0 4px 16px rgba(0,0,0,0.1); }
        .card h2 { color: #1a237e; margin-bottom: 8px; text-align: center; }
        .uid-display { text-align: center; background: #e8eaf6; border-radius: 10px; padding: 12px; margin: 16px 0 24px; }
        .uid-display span { color: #3949ab; font-weight: bold; font-size: 18px; letter-spacing: 1px; }
        .error-msg { background: #ffebee; color: #c62828; padding: 14px 18px; border-radius: 8px; text-align: center; margin-top: 20px; }
        .report-card { background: #f8fafb; border-radius: 10px; padding: 18px 22px; margin-bottom: 12px; display: flex; justify-content: space-between; align-items: center; }
        .report-card .type { font-weight: bold; color: #1a237e; font-size: 16px; margin-bottom: 3px; }
        .report-card .date { color: #999; font-size: 12px; }
        .btn-download { padding: 8px 18px; background: #2e7d32; color: white; text-decoration: none; border-radius: 6px; font-size: 13px; font-weight: bold; }
        .btn-download:hover { background: #388e3c; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="page">
        <div class="card">
            <h2>📄 Diagnostic Report</h2>
            <div class="uid-display">
                <span>Appointment ID: ${appointmentUid}</span>
            </div>

            <c:if test="${not empty errorMessage}">
                <div class="error-msg">${errorMessage}</div>
            </c:if>

            <c:if test="${not empty reports}">
                <c:forEach var="report" items="${reports}">
                    <div class="report-card">
                        <div>
                            <div class="type">${report.reportType}</div>
                            <div class="date">Uploaded: ${report.uploadedDate}</div>
                        </div>
                        <a href="${pageContext.request.contextPath}/report/download/${report.reportId}" class="btn-download">⬇ Download</a>
                    </div>
                </c:forEach>
            </c:if>
        </div>
    </div>

</body>
</html>
