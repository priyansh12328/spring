<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Patients - LabNex Diagnostics</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; }
        .page { max-width: 1200px; margin: 0 auto; padding: 30px 20px; }
        
        .back-btn { display: inline-block; margin-bottom: 20px; padding: 10px 20px; background: #6a1b9a; color: white; text-decoration: none; border-radius: 4px; transition: all 0.2s; }
        .back-btn:hover { background: #7b1fa2; transform: translateX(-3px); }
        
        .stats-row { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px; margin-bottom: 30px; }
        .stat-card { background: white; padding: 22px; border-radius: 12px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); border-left: 5px solid #7b1fa2; }
        .stat-card h3 { color: #4a148c; font-size: 28px; font-weight: 800; margin: 0 0 5px 0; }
        .stat-card p { color: #666; font-size: 13px; margin: 0; }
        
        .filters { background: white; padding: 20px; border-radius: 12px; margin-bottom: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); display: flex; gap: 10px; flex-wrap: wrap; }
        .filters input { flex: 1; min-width: 200px; padding: 11px 14px; border: 2px solid #e0e0e0; border-radius: 8px; font-size: 14px; transition: border-color 0.2s; }
        .filters input:focus { outline: none; border-color: #6a1b9a; }
        .filters button { padding: 11px 22px; background: #6a1b9a; color: white; border: none; border-radius: 8px; cursor: pointer; font-weight: 600; transition: all 0.2s; font-size: 14px; }
        .filters button:hover { background: #7b1fa2; transform: translateY(-1px); box-shadow: 0 4px 12px rgba(106,27,154,0.25); }
        .filters button:last-of-type { background: #6c757d; }
        .filters button:last-of-type:hover { background: #5a6268; }
        
        .table-scroll { overflow-x: auto; border-radius: 12px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        table { width: 100%; background: white; border-collapse: collapse; }
        th { background: #6a1b9a; color: white; padding: 16px 14px; text-align: left; font-size: 13px; font-weight: 600; }
        td { padding: 15px 14px; border-bottom: 1px solid #f0f0f0; font-size: 13px; }
        tr:hover { background: #f8fafb; }
        tr:last-child td { border-bottom: none; }
        
        .patient-info { display: flex; flex-direction: column; }
        .patient-name { font-weight: 700; color: #6a1b9a; margin-bottom: 3px; }
        .patient-email { color: #999; font-size: 12px; }
        
        .badge { display: inline-block; padding: 4px 10px; border-radius: 12px; font-size: 11px; font-weight: 700; }
        .badge-active { background: #d4edda; color: #155724; }
        .badge-inactive { background: #f8d7da; color: #721c24; }
        
        .action-cell { display: flex; gap: 6px; }
        .btn-view { background: #6a1b9a; color: white; padding: 7px 14px; text-decoration: none; border-radius: 8px; font-size: 12px; font-weight: 600; display: inline-block; transition: all 0.2s; white-space: nowrap; }
        .btn-view:hover { background: #7b1fa2; transform: translateY(-2px); box-shadow: 0 3px 10px rgba(106,27,154,0.25); color: white; }
        
        .no-data { text-align: center; padding: 60px 20px; color: #999; background: white; border-radius: 12px; }
        .no-data h2 { color: #6a1b9a; margin-bottom: 10px; font-size: 20px; }
    </style>
</head>
<body>

<jsp:include page="header.jsp"/>

<div class="page">
    <!-- PAGE HEADER BANNER -->
    <div style="background:linear-gradient(135deg,#4a148c,#6a1b9a); color:white; border-radius:20px; padding:28px 36px; margin-bottom:26px; display:flex; justify-content:space-between; align-items:center;">
        <div>
            <h2 style="font-size:24px; font-weight:700; margin-bottom:5px;">👥 Manage All Patients</h2>
            <p style="color:#e1bee7; font-size:14px;">View, manage, and monitor all registered patients in the system</p>
        </div>
        <div style="background:rgba(255,255,255,0.15); border:1px solid rgba(255,255,255,0.2); border-radius:12px; padding:8px 20px; font-size:14px; font-weight:600; white-space:nowrap;">📊 Patient Management</div>
    </div>
    
    <a href="${pageContext.request.contextPath}/admin/dashboard" class="back-btn">← Back to Dashboard</a>
    
    <!-- STATS -->
    <div class="stats-row">
        <div class="stat-card">
            <h3>${totalPatients}</h3>
            <p>Total Registered Patients</p>
        </div>
        <div class="stat-card">
            <h3>${totalPatients > 0 ? totalPatients : 0}</h3>
            <p>Active Patients</p>
        </div>
    </div>
    
    <!-- SEARCH & FILTER -->
    <div class="filters">
        <input type="text" id="searchInput" placeholder="🔍 Search by name, email, or phone...">
        <button onclick="filterTable()">Search</button>
        <button onclick="clearSearch()" style="background: #6c757d;">Clear</button>
    </div>
    
    <!-- PATIENTS TABLE -->
    <c:if test="${not empty patients}">
        <div class="table-scroll">
            <table id="patientTable">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Patient Name</th>
                        <th>Contact Info</th>
                        <th>Age</th>
                        <th>Gender</th>
                        <th>Address</th>
                        <th>Registered Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="patient" items="${patients}">
                        <tr>
                            <td>#${patient.patientId}</td>
                            <td>
                                <div class="patient-info">
                                    <span class="patient-name">${patient.name}</span>
                                    <span class="patient-email">${patient.user.email}</span>
                                </div>
                            </td>
                            <td>
                                <div style="line-height: 1.6;">
                                    <div> ${patient.mobile}</div>
                                    <span style="color: #999; font-size: 11px;">Phone</span>
                                </div>
                            </td>
                            <td>${patient.age} years</td>
                            <td>
                                <c:choose>
                                    <c:when test="${patient.gender == 'MALE'}"> Male</c:when>
                                    <c:when test="${patient.gender == 'FEMALE'}"> Female</c:when>
                                    <c:otherwise>${patient.gender}</c:otherwise>
                                </c:choose>
                            </td>
                            <td style="max-width: 200px; overflow: hidden; text-overflow: ellipsis;">${patient.address}</td>
                            <td>${patient.registeredDate}</td>
                            <td class="action-cell">
                                <a href="${pageContext.request.contextPath}/admin/patients/${patient.patientId}" class="btn-view">👁️ View Details</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </c:if>
    
    <c:if test="${empty patients}">
        <div class="no-data">
            <h2> No Patients Found</h2>
            <p>No patients have registered yet. Check back later!</p>
        </div>
    </c:if>
</div>

<script>
    function filterTable() {
        const input = document.getElementById("searchInput").value.toLowerCase();
        const table = document.getElementById("patientTable");
        if (!table) return;
        
        const rows = table.getElementsByTagName("tr");
        let count = 0;
        
        for (let i = 1; i < rows.length; i++) {
            const row = rows[i];
            const text = row.textContent.toLowerCase();
            if (text.includes(input)) {
                row.style.display = "";
                count++;
            } else {
                row.style.display = "none";
            }
        }
        
        if (count === 0) {
            console.log("No results found");
        }
    }
    
    function clearSearch() {
        document.getElementById("searchInput").value = "";
        filterTable();
    }
    
    // Allow Enter key to search
    document.addEventListener("DOMContentLoaded", function() {
        const searchInput = document.getElementById("searchInput");
        if (searchInput) {
            searchInput.addEventListener("keyup", function(event) {
                if (event.key === "Enter") {
                    filterTable();
                }
            });
        }
    });
</script>

<jsp:include page="footer.jsp"/>
</body>
</html>
