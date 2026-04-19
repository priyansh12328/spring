<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Patient Details - LabNex Diagnostics</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; }
        .container { max-width: 900px; margin: 40px auto; padding: 0 20px; }
        .back-btn { display: inline-block; margin-bottom: 20px; padding: 10px 20px; background: #6c757d; color: white; text-decoration: none; border-radius: 4px; font-size: 14px; }
        .back-btn:hover { background: #5a6268; }
        
        .card { background: white; border-radius: 12px; padding: 30px; box-shadow: 0 3px 12px rgba(0,0,0,0.08); margin-bottom: 20px; }
        h1 { color: #1a237e; font-size: 28px; margin-bottom: 5px; display: flex; align-items: center; gap: 10px; }
        .subtitle { color: #666; font-size: 14px; margin-bottom: 20px; }
        
        .patient-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 20px; }
        @media (max-width: 768px) { .patient-grid { grid-template-columns: 1fr; } }
        
        .info-box { background: #f8fafb; padding: 15px; border-radius: 8px; border-left: 4px solid #667eea; }
        .info-label { font-size: 12px; color: #999; font-weight: 600; text-transform: uppercase; margin-bottom: 5px; }
        .info-value { font-size: 16px; color: #333; font-weight: 500; }
        
        .badge { display: inline-block; padding: 6px 12px; border-radius: 20px; font-size: 12px; font-weight: 600; }
        .badge-success { background: #d4edda; color: #155724; }
        .badge-info { background: #d1ecf1; color: #0c5460; }
        
        .action-buttons { display: flex; gap: 10px; margin-top: 20px; }
        .btn { padding: 12px 20px; border: none; border-radius: 6px; cursor: pointer; font-size: 14px; font-weight: bold; text-decoration: none; display: inline-block; }
        .btn-primary { background: #667eea; color: white; }
        .btn-primary:hover { background: #5568d3; }
        .btn-danger { background: #dc3545; color: white; }
        .btn-danger:hover { background: #c82333; }
        
        .divider { height: 1px; background: #e0e0e0; margin: 20px 0; }
        
        table { width: 100%; margin-top: 15px; }
        table th, table td { padding: 10px; text-align: left; border-bottom: 1px solid #ddd; }
        table th { background: #f0f0f0; font-weight: 600; color: #333; }
    </style>
</head>
<body>

<jsp:include page="header.jsp"/>

<div class="container">
    <a href="${pageContext.request.contextPath}/admin/patients" class="back-btn">← Back to Patient List</a>
    
    <c:if test="${patient != null}">
        <!-- PATIENT HEADER -->
        <div class="card">
            <h1>👤 Patient Profile</h1>
            <p class="subtitle">ID: <strong>#PAT-${patient.patientId}</strong></p>
            
            <div class="patient-grid">
                <div class="info-box">
                    <div class="info-label">Full Name</div>
                    <div class="info-value">${patient.name}</div>
                </div>
                
                <div class="info-box">
                    <div class="info-label">Email</div>
                    <div class="info-value">${patient.user.email}</div>
                </div>
                
                <div class="info-box">
                    <div class="info-label">Phone Number</div>
                    <div class="info-value">${patient.mobile}</div>
                </div>
                
                <div class="info-box">
                    <div class="info-label">Age</div>
                    <div class="info-value">${patient.age} years</div>
                </div>
                
                <div class="info-box">
                    <div class="info-label">Gender</div>
                    <div class="info-value">
                        <c:choose>
                            <c:when test="${patient.gender == 'MALE'}">👨 Male</c:when>
                            <c:when test="${patient.gender == 'FEMALE'}">👩 Female</c:when>
                            <c:otherwise>${patient.gender}</c:otherwise>
                        </c:choose>
                    </div>
                </div>
                
                <div class="info-box">
                    <div class="info-label">Account Status</div>
                    <div class="info-value">
                        <span class="badge badge-success">✓ Active</span>
                    </div>
                </div>
                
                <div class="info-box">
                    <div class="info-label">Registration Date</div>
                    <div class="info-value">${patient.registeredDate}</div>
                </div>
                
                <div class="info-box">
                    <div class="info-label">User ID</div>
                    <div class="info-value">#${patient.user.userId}</div>
                </div>
            </div>
            
            <div class="divider"></div>
            
            <h3 style="color: #1a237e; margin-bottom: 10px;">📍 Address</h3>
            <div class="info-box" style="grid-column: 1/-1;">
                <div class="info-value">${patient.address}</div>
            </div>
        </div>
        
        <!-- QUICK ACTIONS -->
        <div class="card">
            <h3 style="color: #1a237e; margin-bottom: 15px;">⚡ Quick Actions</h3>
            <div class="action-buttons">
                <a href="${pageContext.request.contextPath}/admin/patients" class="btn btn-primary">📋 View All Patients</a>
                <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-primary">🏠 Admin Dashboard</a>
            </div>
        </div>
    </c:if>
    
    <c:if test="${patient == null}">
        <div class="card" style="text-align: center; padding: 60px;">
            <h2 style="color: #999;">❌ Patient Not Found</h2>
            <p style="color: #999; margin-top: 10px;">The patient you're looking for doesn't exist.</p>
            <a href="${pageContext.request.contextPath}/admin/patients" class="btn btn-primary" style="margin-top: 20px;">← Back to Patients</a>
        </div>
    </c:if>
</div>

<jsp:include page="footer.jsp"/>
</body>
</html>
