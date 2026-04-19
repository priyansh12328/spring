<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - Labnex Diagnostics</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; min-height: 100vh; }
        .profile-container { max-width: 800px; margin: 0 auto; padding: 40px 20px; }
        .profile-header { background: linear-gradient(135deg, #1a237e, #283593); color: white; border-radius: 20px; padding: 40px; margin-bottom: 30px; text-align: center; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        .profile-header .avatar { width: 100px; height: 100px; border-radius: 50%; background: rgba(255,255,255,0.2); display: flex; align-items: center; justify-content: center; font-size: 45px; font-weight: bold; margin: 0 auto 20px; border: 3px solid white; }
        .profile-header h2 { font-size: 28px; font-weight: 700; margin-bottom: 10px; }
        .profile-header .status { display: inline-block; background: rgba(76,175,80,0.2); border: 1px solid #4caf50; color: #4caf50; padding: 6px 16px; border-radius: 20px; font-size: 13px; font-weight: 600; }
        .profile-card { background: white; border-radius: 14px; padding: 30px; box-shadow: 0 2px 10px rgba(0,0,0,0.07); margin-bottom: 24px; }
        .profile-card h3 { color: #1a237e; font-size: 18px; font-weight: 700; margin-bottom: 20px; padding-bottom: 12px; border-bottom: 2px solid #f0f0f0; }
        .form-group { margin-bottom: 20px; }
        .form-group label { color: #666; font-size: 13px; font-weight: 600; text-transform: uppercase; margin-bottom: 8px; display: block; }
        .form-group input, .form-group select, .form-group textarea { width: 100%; padding: 12px 14px; border: 2px solid #e0e0e0; border-radius: 8px; font-family: 'Segoe UI', sans-serif; font-size: 14px; transition: border-color 0.2s; }
        .form-group input:focus, .form-group select:focus, .form-group textarea:focus { outline: none; border-color: #1a237e; background: #f9f9f9; }
        .form-group input:disabled { background: #f5f5f5; color: #999; cursor: not-allowed; }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
        .form-row.full { grid-template-columns: 1fr; }
        .button-group { display: flex; gap: 12px; justify-content: flex-end; margin-top: 28px; }
        .btn-edit { padding: 10px 24px; background: #666; color: white; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.2s; display: inline-flex; align-items: center; gap: 8px; }
        .btn-edit:hover { background: #555; }
        .btn-save { padding: 10px 24px; background: #1a237e; color: white; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.2s; display: none; }
        .btn-save:hover { background: #283593; }
        .btn-cancel { padding: 10px 24px; background: #e0e0e0; color: #666; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.2s; display: none; }
        .btn-cancel:hover { background: #d0d0d0; }
        .alert-box { background: #e8f5e9; border-left: 4px solid #4caf50; color: #2e7d32; padding: 14px 18px; border-radius: 8px; margin-bottom: 20px; font-size: 14px; }
        .info-section { background: #f5f5f5; border-radius: 12px; padding: 20px; margin-top: 20px; }
        .info-row { display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid #e0e0e0; font-size: 14px; }
        .info-row:last-child { border-bottom: none; }
        .info-row .label { color: #666; font-weight: 600; }
        .info-row .value { color: #333; font-weight: 700; }
        @media(max-width: 576px) { .form-row { grid-template-columns: 1fr; } .button-group { flex-direction: column; } }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <!-- PAGE BANNER -->
    <div style="width:100%; background:linear-gradient(135deg,#4a148c,#7b1fa2); color:white; padding:28px 20px;">
        <div style="max-width:800px; margin:0 auto;">
            <h1 style="font-size:24px; font-weight:700; margin-bottom:5px;">👤 My Profile</h1>
            <p style="color:#e1bee7; font-size:14px;">Manage your personal information and health details</p>
        </div>
    </div>

    <div class="profile-container">

        <!-- SUCCESS MESSAGE -->
        <c:if test="${not empty message}">
            <div class="alert-box">
                ✓ ${message}
            </div>
        </c:if>

        <!-- PROFILE FORM -->
        <div class="profile-card">
            <h3>📋 Personal Information</h3>
            <form action="${pageContext.request.contextPath}/patient/profile/update" method="post" id="profileForm">
                <input type="hidden" name="patientId" value="${patient.patientId}">
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Full Name</label>
                        <input type="text" name="name" id="nameInput" value="${patient.name}" disabled required>
                    </div>
                    <div class="form-group">
                        <label>Email (Read Only)</label>
                        <input type="email" value="${patient.user.email}" readonly>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Mobile Number</label>
                        <input type="tel" name="mobile" id="mobileInput" value="${patient.mobile}" disabled required pattern="[0-9]{10}">
                    </div>
                    <div class="form-group">
                        <label>Age</label>
                        <input type="number" name="age" id="ageInput" value="${patient.age}" disabled required min="1" max="120">
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Gender</label>
                        <select name="gender" id="genderInput" disabled>
                            <option value="MALE" ${patient.gender == 'MALE' ? 'selected' : ''}>Male</option>
                            <option value="FEMALE" ${patient.gender == 'FEMALE' ? 'selected' : ''}>Female</option>
                            <option value="OTHER" ${patient.gender == 'OTHER' ? 'selected' : ''}>Other</option>
                        </select>
                    </div>
                </div>

                <div class="form-row full">
                    <div class="form-group">
                        <label>Address</label>
                        <textarea name="address" id="addressInput" rows="3" disabled required>${patient.address}</textarea>
                    </div>
                </div>

                <div class="button-group">
                    <button type="button" id="editBtn" class="btn-edit" onclick="toggleEdit()">
                        ✎ Edit Profile
                    </button>
                    <button type="button" id="cancelBtn" class="btn-cancel" onclick="toggleEdit()">
                        ✕ Cancel
                    </button>
                    <button type="submit" id="saveBtn" class="btn-save">
                        ✓ Save Changes
                    </button>
                </div>
            </form>
        </div>

        <!-- ACCOUNT INFO -->
        <div class="profile-card">
            <h3>🔐 Account Information</h3>
            <div class="info-section">
                <div class="info-row">
                    <span class="label">Patient ID:</span>
                    <span class="value">${patient.patientId}</span>
                </div>
                <div class="info-row">
                    <span class="label">Email:</span>
                    <span class="value">${patient.user.email}</span>
                </div>
                <div class="info-row">
                    <span class="label">Account Status:</span>
                    <span class="value" style="color: #4caf50;">Active</span>
                </div>
                <div class="info-row">
                    <span class="label">Last Login:</span>
                    <span class="value">Today</span>
                </div>
            </div>
        </div>

    </div>

    <%@ include file="footer.jsp" %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function toggleEdit() {
            const inputs = document.querySelectorAll('#nameInput, #mobileInput, #ageInput, #genderInput, #addressInput');
            const editBtn = document.getElementById('editBtn');
            const saveBtn = document.getElementById('saveBtn');
            const cancelBtn = document.getElementById('cancelBtn');
            
            inputs.forEach(input => {
                input.disabled = !input.disabled;
            });
            
            if (editBtn.style.display === 'none') {
                editBtn.style.display = 'inline-flex';
                saveBtn.style.display = 'none';
                cancelBtn.style.display = 'none';
            } else {
                editBtn.style.display = 'none';
                saveBtn.style.display = 'inline-block';
                cancelBtn.style.display = 'inline-block';
            }
        }
    </script>

</body>
</html>