<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Packages - Labnex Diagnostics</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; }
        .page { max-width: 1000px; margin: 0 auto; padding: 30px 20px; }
        .page-header { text-align: center; margin-bottom: 30px; }
        .page-header h2 { color: #1a237e; font-size: 28px; }
        .page-header p { color: #888; font-size: 14px; margin-top: 5px; }
        .packages-grid { display: flex; gap: 22px; flex-wrap: wrap; justify-content: center; }
        .package-card { background: white; border-radius: 14px; padding: 28px; width: 290px; box-shadow: 0 3px 12px rgba(0,0,0,0.08); transition: transform 0.2s; }
        .package-card:hover { transform: translateY(-4px); }
        .package-card h3 { color: #1a237e; font-size: 20px; margin-bottom: 8px; }
        .package-card .desc { color: #888; font-size: 13px; margin-bottom: 15px; line-height: 1.4; }
        .package-card .price { font-size: 28px; font-weight: bold; color: #2e7d32; margin-bottom: 15px; }
        .package-card .price span { font-size: 14px; color: #999; font-weight: normal; }
        .tests-list { list-style: none; margin-bottom: 20px; }
        .tests-list li { padding: 6px 0; border-bottom: 1px solid #f0f0f0; font-size: 13px; color: #555; }
        .tests-list li:last-child { border-bottom: none; }
        .tests-list li::before { content: "✓ "; color: #2e7d32; font-weight: bold; }
        .btn-book { display: block; width: 100%; padding: 12px; background: linear-gradient(135deg, #1a237e, #283593); color: white; border: none; border-radius: 8px; font-size: 15px; font-weight: bold; cursor: pointer; text-decoration: none; text-align: center; transition: transform 0.2s; }
        .btn-book:hover { transform: scale(1.03); }
        .empty-msg { text-align: center; color: #999; padding: 60px; font-size: 16px; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <!-- BANNER -->
    <div style="width: 100%; height: 280px; background: linear-gradient(135deg, #4a148c 0%, #7b1fa2 100%); overflow: hidden;">
        <img src="${pageContext.request.contextPath}/images/banners/banner-packages.png" alt="Packages Banner" style="width: 100%; height: 100%; object-fit: cover;" onerror="this.style.display='none'; this.parentElement.style.background='linear-gradient(135deg, #4a148c 0%, #7b1fa2 100%)'">
    </div>

    <div class="page">
        <div class="page-header">
            <h2>📦 Test Packages</h2>
            <p>Choose a package and book your appointment</p>
        </div>

        <div class="packages-grid">
            <c:if test="${empty packages}">
                <div class="empty-msg">No packages available at the moment. Please check back later.</div>
            </c:if>

            <c:forEach var="pkg" items="${packages}">
                <div class="package-card">
                    <h3>${pkg.packageName}</h3>
                    <p class="desc">${pkg.description}</p>
                    <div class="price">₹${pkg.price} <span>/ package</span></div>

                    <!-- Tests included in this package -->
                    <ul class="tests-list">
                        <c:forEach var="pt" items="${pkg.packageTests}">
                            <li>${pt.diagnosticTest.testName} <span style="color:#999;">(${pt.diagnosticTest.testType})</span></li>
                        </c:forEach>
                    </ul>

                    <a href="${pageContext.request.contextPath}/appointment/book/dateTime/${pkg.packageId}" class="btn-book">📅 Book Now</a>
                </div>
            </c:forEach>
        </div>
    </div>

</body>
</html>
