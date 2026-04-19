<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Book Appointment - Step 1 - Labnex Diagnostics</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; }
        .page { max-width: 900px; margin: 0 auto; padding: 30px 20px; }
        .progress { display: flex; justify-content: center; align-items: center; gap: 0; margin-bottom: 35px; }
        .step { width: 40px; height: 40px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 16px; color: white; }
        .step.active { background: #1a237e; }
        .step.done { background: #2e7d32; }
        .step.pending { background: #ccc; }
        .step-line { width: 60px; height: 4px; background: #e0e0e0; }
        .step-line.done { background: #2e7d32; }
        .page-header { text-align: center; margin-bottom: 25px; }
        .page-header h2 { color: #1a237e; font-size: 24px; }
        .page-header p { color: #888; font-size: 14px; margin-top: 4px; }
        .packages-grid { display: flex; gap: 20px; flex-wrap: wrap; justify-content: center; }
        .package-card { background: white; border-radius: 14px; padding: 26px; width: 260px; box-shadow: 0 3px 12px rgba(0,0,0,0.08); text-align: center; transition: transform 0.2s; border: 2px solid transparent; }
        .package-card:hover { transform: translateY(-3px); border-color: #1a237e; }
        .package-card h3 { color: #1a237e; margin-bottom: 6px; }
        .package-card .price { font-size: 26px; font-weight: bold; color: #2e7d32; margin: 12px 0; }
        .package-card .tests { font-size: 12px; color: #888; margin-bottom: 16px; line-height: 1.6; }
        .btn-select { display: block; padding: 11px; background: #1a237e; color: white; text-decoration: none; border-radius: 8px; font-size: 14px; font-weight: bold; }
        .btn-select:hover { background: #283593; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <div class="page">

        <!-- PAGE HEADER BANNER -->
        <div style="background:linear-gradient(135deg,#4a148c,#7b1fa2); color:white; border-radius:20px; padding:28px 36px; margin-bottom:26px; display:flex; justify-content:space-between; align-items:center;">
            <div>
                <h2 style="font-size:24px; font-weight:700; margin-bottom:5px;">📦 Book Your Test</h2>
                <p style="color:#e1bee7; font-size:14px;">Select a package and complete your appointment booking</p>
            </div>
            <div style="background:rgba(255,255,255,0.15); border:1px solid rgba(255,255,255,0.2); border-radius:12px; padding:8px 20px; font-size:14px; font-weight:600; white-space:nowrap;">Step 1 of 3</div>
        </div>

        <!-- PROGRESS BAR -->
        <div class="progress">
            <div class="step active">1</div>
            <div class="step-line"></div>
            <div class="step pending">2</div>
            <div class="step-line"></div>
            <div class="step pending">3</div>
        </div>

        <div class="page-header">
            <h2>📦 Select a Package</h2>
            <p>Choose the test package you want to book</p>
        </div>

        <div class="packages-grid">
            <c:forEach var="pkg" items="${packages}">
                <div class="package-card">
                    <h3>${pkg.packageName}</h3>
                    <div class="price">₹${pkg.price}</div>
                    <div class="tests">
                        <c:forEach var="pt" items="${pkg.packageTests}" varStatus="status">
                            ${pt.diagnosticTest.testName}<c:if test="${!status.last}">, </c:if>
                        </c:forEach>
                    </div>
                    <a href="${pageContext.request.contextPath}/appointment/book/dateTime/${pkg.packageId}" class="btn-select">Select →</a>
                </div>
            </c:forEach>
        </div>
    </div>

</body>
</html>
