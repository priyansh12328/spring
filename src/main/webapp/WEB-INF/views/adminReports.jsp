<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Reports - Labnex Diagnostics</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; }
        .page { max-width: 1000px; margin: 0 auto; padding: 30px 20px; }
        .page-header { margin-bottom: 26px; }
        .page-header h2 { color: #1a237e; font-size: 26px; font-weight: 700; }
        .page-header p { color: #888; font-size: 14px; margin-top: 4px; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <!-- BANNER -->
    <div style="width: 100%; height: 280px; background: linear-gradient(135deg, #1a237e 0%, #283593 100%); overflow: hidden;">
        <img src="${pageContext.request.contextPath}/images/banners/banner-reports.png" alt="Reports Banner" style="width: 100%; height: 100%; object-fit: cover;" onerror="this.style.display='none'; this.parentElement.style.background='linear-gradient(135deg, #1a237e 0%, #283593 100%)'">
    </div>

    <div class="page">
        <div class="page-header">
            <h2> Manage Reports</h2>
            <p>Upload diagnostic reports to patient appointments using their Appointment ID</p>
        </div>

        <div style="margin-top: 20px;">
            <c:if test="${not empty errorMessage}">
                <div style="background: #ffebee; padding: 10px; margin-bottom: 15px; border-left: 4px solid #c62828; color: #c62828;">
                    ${errorMessage}
                </div>
            </c:if>
            <c:if test="${not empty successMessage}">
                <div style="background: #e8f5e9; padding: 10px; margin-bottom: 15px; border-left: 4px solid #2e7d32; color: #2e7d32;">
                    ${successMessage}
                </div>
            </c:if>

            <form method="POST" action="${pageContext.request.contextPath}/admin/reports/upload" enctype="multipart/form-data" onsubmit="return validateUpload()">
                <table border="0" cellpadding="10" cellspacing="0" width="100%">
                    <tr>
                        <td>
                            <label><strong>Appointment ID</strong></label><br>
                            <input type="text" name="appointmentUid" id="apptUid" value="${not empty appointmentUid ? appointmentUid : ''}" placeholder="DIA-2026-APT-697993" style="width: 300px; padding: 8px; border: 1px solid #ddd; border-radius: 4px;" required>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <label><strong>Report Type</strong></label><br>
                            <select name="reportType" id="repType" style="width: 300px; padding: 8px; border: 1px solid #ddd; border-radius: 4px;" required>
                                <option value="">-- Select Type --</option>
                                <option value="MRI">MRI</option>
                                <option value="CT_SCAN">CT Scan</option>
                                <option value="X_RAY">X-Ray</option>
                                <option value="SONOGRAPHY">Sonography</option>
                                <option value="BLOOD">Blood Test</option>
                                <option value="ECG">ECG</option>
                                <option value="THYROID">Thyroid</option>
                                <option value="LIPID_PROFILE">Lipid Profile</option>
                                <option value="OTHER">Other</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <label><strong>Upload Files (Multiple)</strong></label><br>
                            <input type="file" name="pdfFile" id="pdfFile" accept=".pdf,.jpg,.jpeg,.png" multiple style="padding: 8px; border: 1px solid #ddd; border-radius: 4px; width: 300px;" required>
                            <p style="font-size: 12px; color: #666; margin-top: 5px;">Supported: PDF, JPG, PNG (max 20 MB each)</p>
                            <div id="fileNameDisplay" style="margin-top: 10px; font-size: 12px; color: #2e7d32;"></div>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <input type="hidden" name="filePath" value="">
                            <button type="submit" style="padding: 10px 20px; background: #333; color: white; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; margin-top: 10px;">Upload Report</button>
                        </td>
                    </tr>
                </table>
            </form>
        </div>
    </div>

    <script>
        function validateUpload() {
            var uid  = document.getElementById('apptUid').value.trim();
            var type = document.getElementById('repType').value;
            var file = document.getElementById('pdfFile');

            if (!uid) {
                alert('Please enter an Appointment ID.');
                return false;
            }
            if (!type) {
                alert('Please select a Report Type.');
                return false;
            }
            if (!file.files || file.files.length === 0) {
                alert('Please select at least one file to upload.');
                return false;
            }
            
            for (var i = 0; i < file.files.length; i++) {
                var sz = file.files[i].size;
                if (sz > 20 * 1024 * 1024) {
                    alert('File ' + file.files[i].name + ' is too large. Maximum allowed size is 20 MB.');
                    return false;
                }
            }
            return true;
        }

        function updateFileDisplay() {
            var fileInput = document.getElementById('pdfFile');
            var display = document.getElementById('fileNameDisplay');
            
            if (fileInput.files && fileInput.files.length > 0) {
                var fileList = 'Selected files: ';
                for (var i = 0; i < fileInput.files.length; i++) {
                    fileList += '<br>' + (i + 1) + '. ' + fileInput.files[i].name;
                }
                display.innerHTML = fileList;
            } else {
                display.innerHTML = '';
            }
        }

        document.getElementById('pdfFile').addEventListener('change', function() {
            updateFileDisplay();
        });
    </script>

</body>
</html>
