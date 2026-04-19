<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Appointments - Labnex Diagnostics</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; }
        .page { max-width: 1100px; margin: 0 auto; padding: 30px 20px; }
        .page-header { margin-bottom: 22px; }
        .page-header h2 { color: #1a237e; font-size: 24px; font-weight: 800; margin-bottom: 4px; }
        .page-header p  { color: #888; font-size: 14px; }
        .table-scroll { overflow-x: auto; border-radius: 12px; }
        table { width: 100%; background: white; border-radius: 12px; overflow: hidden; box-shadow: 0 3px 12px rgba(0,0,0,0.08); }
        th { background: #1a237e; color: white; padding: 13px 16px; text-align: left; font-size: 13px; font-weight: 600; }
        td { padding: 14px 16px; border-bottom: 1px solid #f0f0f0; font-size: 13px; color: #555; }
        tr:last-child td { border-bottom: none; }
        tr:hover { background: #fafafa; }
        .uid { font-weight: bold; color: #1a237e; font-size: 14px; }
        .status-pending { color: #ff9800; font-weight: 700; }
        .status-approved { color: #2e7d32; font-weight: 700; }
        .status-rejected { color: #c62828; font-weight: 700; }
        .status-rescheduled { color: #1565c0; font-weight: 700; }
        .actions { display: flex; gap: 6px; flex-wrap: wrap; }
        .btn-sm { padding: 5px 13px; border: none; border-radius: 20px; font-size: 12px; font-weight: 600; cursor: pointer; text-decoration: none; transition: all 0.15s; white-space: nowrap; }
        .btn-approve    { background: #e8f5e9; color: #2e7d32; border: 1px solid #c8e6c9; }
        .btn-approve:hover    { background: #c8e6c9; }
        .btn-reject     { background: #ffebee; color: #c62828; border: 1px solid #ffcdd2; }
        .btn-reject:hover     { background: #ffcdd2; }
        .btn-reschedule { background: #e3f2fd; color: #1565c0; border: 1px solid #bbdefb; }
        .btn-reschedule:hover { background: #bbdefb; }
        .empty-msg { text-align: center; color: #999; padding: 60px 20px; background: white; border-radius: 12px; font-size: 15px; }
        .two-col { display: flex; gap: 30px; }
        .form-section { background: white; border-radius: 8px; padding: 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.05); min-width: 300px; }
        .form-section h3 { font-size: 16px; color: #333; margin-bottom: 18px; font-weight: 600; }
        .form-group { margin-bottom: 16px; }
        .form-group label { display: block; color: #555; font-size: 13px; font-weight: 500; margin-bottom: 5px; }
        .form-group input, .form-group select { width: 100%; padding: 8px 12px; border: 1px solid #ddd; border-radius: 4px; font-size: 13px; outline: none; }
        .form-group input:focus, .form-group select:focus { border-color: #888; }
        .form-btn { width: 100%; padding: 10px; background: #333; color: white; border: none; border-radius: 4px; font-size: 13px; font-weight: 600; cursor: pointer; margin-top: 8px; }
        .form-btn:hover { background: #555; }
        .table-section { flex: 1; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <!-- BANNER -->
    <div style="width: 100%; height: 280px; background: linear-gradient(135deg, #1a237e 0%, #283593 100%); overflow: hidden;">
        <img src="${pageContext.request.contextPath}/images/banners/banner-appointments.png" alt="Appointments Banner" style="width: 100%; height: 100%; object-fit: cover;" onerror="this.style.display='none'; this.parentElement.style.background='linear-gradient(135deg, #1a237e 0%, #283593 100%)'">
    </div>

    <div class="page">
        <div class="page-header">
            <h2>Manage Appointments</h2>
            <p>View all patient appointments (All appointments are automatically approved)</p>
        </div>

        <div class="two-col">
            <!-- PATIENT STATUS UPDATE FORM -->
            <div class="form-section">
                <h3>Patient Update</h3>
                <c:if test="${not empty successMessage}">
                    <div style="background: #e8f5e9; border-left: 4px solid #2e7d32; color: #2e7d32; padding: 12px; margin-bottom: 15px; border-radius: 4px; font-size: 12px;">
                        ${successMessage}
                    </div>
                </c:if>
                <c:if test="${not empty errorMessage}">
                    <div style="background: #ffebee; border-left: 4px solid #c62828; color: #c62828; padding: 12px; margin-bottom: 15px; border-radius: 4px; font-size: 12px;">
                        ${errorMessage}
                    </div>
                </c:if>
                <form action="${pageContext.request.contextPath}/admin/appointments/updateStatus" method="POST" onsubmit="return validateStatusForm()">
                    <div class="form-group">
                        <label>Appointment ID (UID) <span style="color:red;">*</span></label>
                        <input type="text" id="appointmentId" name="appointmentId" placeholder="e.g. DIA-2026-APT-697993" required>
                    </div>
                    <div class="form-group">
                        <label>Patient Name <span style="color:red;">*</span></label>
                        <input type="text" id="patientName" name="patientName" placeholder="Enter patient name" required>
                    </div>
                    <div class="form-group">
                        <label>Verification Status <span style="color:red;">*</span></label>
                        <select id="verificationStatus" name="verificationStatus" required>
                            <option value="">-- Select Status --</option>
                            <option value="ATTENDED">✅ Patient Attended</option>
                            <option value="NOT_ATTENDED">❌ Patient Did Not Attend</option>
                            <option value="LATE">⏱️ Patient Attended Late</option>
                        </select>
                    </div>
                    <button type="submit" class="form-btn">Update Status</button>
                </form>
            </div>

            <!-- APPOINTMENTS TABLE -->
            <div class="table-section">
                <c:if test="${empty appointments}">
                    <div class="empty-msg">No appointments found.</div>
                </c:if>

                <c:if test="${not empty appointments}">
                    <div class="table-scroll"><table>
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Appointment ID</th>
                                <th>Patient</th>
                                <th>Package</th>
                                <th>Date & Time</th>
                                <th>Amount</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:set var="i" value="1" />
                            <c:forEach var="appt" items="${appointments}">
                                <tr>
                                    <td>${i}</td>
                                    <td class="uid">${appt.appointmentUid}</td>
                                    <td>
                                        <b>${appt.patient.name}</b><br>
                                        <span style="color:#999;font-size:12px;">${appt.patient.user.email}</span>
                                    </td>
                                    <td>${appt.testPackage.packageName}</td>
                                    <td>${appt.appointmentDate} | ${appt.timeSlot}</td>
                                    <td>₹${appt.totalPrice}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${appt.status == 'APPROVED'}"><span class="status-approved">✅ APPROVED</span></c:when>
                                            <c:when test="${appt.status == 'REJECTED'}"><span class="status-rejected">❌ REJECTED</span></c:when>
                                            <c:otherwise><span>${appt.status}</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                                <c:set var="i" value="${i + 1}" />
                            </c:forEach>
                        </tbody>
                    </table></div>
                </c:if>
            </div>
        </div>
    </div>

    <script>
        function validateStatusForm() {
            const appointmentId = document.getElementById("appointmentId").value.trim();
            const patientName = document.getElementById("patientName").value.trim();
            const verificationStatus = document.getElementById("verificationStatus").value;

            if (!appointmentId || appointmentId.length < 2) {
                alert("Please enter a valid appointment ID");
                return false;
            }

            if (!patientName || patientName.length < 2) {
                alert("Please enter a valid patient name");
                return false;
            }

            if (!verificationStatus) {
                alert("Please select a verification status");
                return false;
            }

            return true;
        }
    </script>

</body>
</html>
