<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Appointments - Labnex Diagnostics</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; }
        .page { max-width: 1400px; margin: 0 auto; padding: 30px 20px; }
        .content-wrapper { display: flex; gap: 25px; }
        .sidebar { width: 320px; flex-shrink: 0; }
        .main-content { flex: 1; min-width: 0; }
        .page-header { margin-bottom: 22px; }
        .page-header h2 { color: #1a237e; font-size: 24px; font-weight: 800; margin-bottom: 4px; }
        .page-header p  { color: #888; font-size: 14px; }
        .update-form { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 3px 12px rgba(0,0,0,0.08); }
        .update-form h3 { color: #1a237e; font-size: 16px; font-weight: 700; margin-bottom: 18px; border-bottom: 2px solid #1a237e; padding-bottom: 12px; }
        .form-group { margin-bottom: 16px; }
        .form-group label { display: block; color: #333; font-size: 13px; font-weight: 600; margin-bottom: 6px; }
        .form-group input, .form-group select { width: 100%; padding: 9px 12px; border: 1px solid #ddd; border-radius: 6px; font-size: 13px; font-family: inherit; }
        .form-group input:focus, .form-group select:focus { outline: none; border-color: #1a237e; background: #f5f5ff; }
        .btn-update { width: 100%; padding: 11px; background: #1a237e; color: white; border: none; border-radius: 6px; font-size: 13px; font-weight: 700; cursor: pointer; transition: all 0.2s; }
        .btn-update:hover { background: #283593; }
        .btn-update:active { transform: scale(0.98); }
        .alert { padding: 14px 16px; border-radius: 8px; margin-bottom: 16px; font-size: 13px; font-weight: 600; }
        .alert-success { background: #e8f5e9; color: #2e7d32; border-left: 4px solid #2e7d32; }
        .alert-error { background: #ffebee; color: #c62828; border-left: 4px solid #c62828; }
        .table-scroll { overflow-x: auto; border-radius: 12px; }
        table { width: 100%; background: white; border-radius: 12px; overflow: hidden; box-shadow: 0 3px 12px rgba(0,0,0,0.08); }
        th { background: #1a237e; color: white; padding: 13px 16px; text-align: left; font-size: 13px; font-weight: 600; }
        td { padding: 14px 16px; border-bottom: 1px solid #f0f0f0; font-size: 13px; color: #555; }
        tr:last-child td { border-bottom: none; }
        tr:hover { background: #fafafa; }
        .uid { font-weight: bold; color: #1a237e; font-size: 14px; cursor: pointer; }
        .uid:hover { text-decoration: underline; }
        .status-pending { color: #ff9800; font-weight: 700; }
        .status-approved { color: #2e7d32; font-weight: 700; }
        .status-rejected { color: #c62828; font-weight: 700; }
        .status-rescheduled { color: #1565c0; font-weight: 700; }
        .status-completed { color: #6a1b9a; font-weight: 700; }
        .actions { display: flex; gap: 6px; flex-wrap: wrap; }
        .btn-sm { padding: 5px 13px; border: none; border-radius: 20px; font-size: 12px; font-weight: 600; cursor: pointer; text-decoration: none; transition: all 0.15s; white-space: nowrap; }
        .btn-approve    { background: #e8f5e9; color: #2e7d32; border: 1px solid #c8e6c9; }
        .btn-approve:hover    { background: #c8e6c9; }
        .btn-reject     { background: #ffebee; color: #c62828; border: 1px solid #ffcdd2; }
        .btn-reject:hover     { background: #ffcdd2; }
        .btn-reschedule { background: #e3f2fd; color: #1565c0; border: 1px solid #bbdefb; }
        .btn-reschedule:hover { background: #bbdefb; }
        .empty-msg { text-align: center; color: #999; padding: 60px 20px; background: white; border-radius: 12px; font-size: 15px; }
        @media (max-width: 1024px) {
            .content-wrapper { flex-direction: column; }
            .sidebar { width: 100%; }
        }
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
            <p>View all patient appointments & update status</p>
        </div>

        <div class="content-wrapper">
            <!-- LEFT SIDEBAR - UPDATE FORM -->
            <div class="sidebar">
                <div class="update-form">
                    <h3>📝 Update Status</h3>
                    
                    <c:if test="${param.success == 'true'}">
                        <div class="alert alert-success">✅ Status updated successfully!</div>
                    </c:if>
                    <c:if test="${param.error == 'true'}">
                        <div class="alert alert-error">❌ Error updating status. Please try again.</div>
                    </c:if>
                    <c:if test="${param.error == 'notfound'}">
                        <div class="alert alert-error">❌ Appointment not found.</div>
                    </c:if>

                    <form method="POST" action="${pageContext.request.contextPath}/admin/appointments/update-status" onsubmit="return validateForm();">
                        <div class="form-group">
                            <label for="appointmentUid">Appointment ID *</label>
                            <input type="text" id="appointmentUid" name="appointmentUid" placeholder="e.g., APT-001-XYZ" required>
                        </div>

                        <div class="form-group">
                            <label for="patientName">Patient Name (Auto-filled)</label>
                            <input type="text" id="patientName" name="patientName" placeholder="Will show when ID is entered" readonly style="background: #f5f5f5; cursor: not-allowed;">
                        </div>

                        <div class="form-group">
                            <label for="status">Status *</label>
                            <select id="status" name="status" required>
                                <option value="">-- Select Status --</option>
                                <option value="PENDING">⏳ Pending</option>
                                <option value="APPROVED">✅ Approved</option>
                                <option value="COMPLETED">🏆 Completed</option>
                                <option value="REJECTED">❌ Rejected</option>
                                <option value="RESCHEDULED">🔄 Rescheduled</option>
                            </select>
                        </div>

                        <button type="submit" class="btn-update">Update Status</button>
                    </form>
                </div>
            </div>

            <!-- RIGHT MAIN CONTENT - TABLE -->
            <div class="main-content">
                <c:if test="${empty appointments}">
                    <div class="empty-msg">No appointments found.</div>
                </c:if>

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
            </div>
        </div>
    </div>

    <script>
        function validateForm() {
            const uid = document.getElementById('appointmentUid').value.trim();
            const status = document.getElementById('status').value;
            
            if (!uid) {
                alert('Please enter Appointment ID');
                return false;
            }
            if (!status) {
                alert('Please select a status');
                return false;
            }
            return true;
        }

        // Auto-fill patient name when appointment ID is clicked on table
        document.querySelectorAll('.uid').forEach(el => {
            el.addEventListener('click', function() {
                const appointmentId = this.textContent;
                document.getElementById('appointmentUid').value = appointmentId;
                document.getElementById('appointmentUid').focus();
                
                // Get patient name from the same row
                const patientCell = this.parentElement.nextElementSibling;
                if (patientCell) {
                    const patientName = patientCell.querySelector('b').textContent;
                    document.getElementById('patientName').value = patientName;
                }
                
                // Scroll sidebar into view
                document.querySelector('.sidebar').scrollIntoView({ behavior: 'smooth', block: 'start' });
            });
        });
    </script>

</body>
</html>
