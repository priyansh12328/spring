<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Tests - Labnex Diagnostics</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; }
        .page { max-width: 1050px; margin: 0 auto; padding: 30px 20px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; }
        .page-header h2 { color: #1a237e; font-size: 24px; }
        .two-col { display: flex; gap: 25px; }
        .form-section { background: white; border-radius: 14px; padding: 28px; box-shadow: 0 3px 12px rgba(0,0,0,0.08); min-width: 320px; }
        .form-section h3 { color: #1a237e; margin-bottom: 18px; font-size: 18px; }
        .form-group { margin-bottom: 14px; }
        .form-group label { display: block; color: #555; font-size: 13px; font-weight: 600; margin-bottom: 5px; }
        .form-group input, .form-group select, .form-group textarea { width: 100%; padding: 10px 14px; border: 2px solid #e0e0e0; border-radius: 8px; font-size: 14px; outline: none; }
        .form-group textarea { resize: vertical; min-height: 80px; font-family: 'Segoe UI', Tahoma, sans-serif; }
        .form-group input:focus, .form-group select:focus { border-color: #1a237e; }
        .btn { padding: 10px 22px; background: linear-gradient(135deg, #2e7d32, #388e3c); color: white; border: none; border-radius: 8px; font-size: 14px; font-weight: bold; cursor: pointer; width: 100%; box-shadow: 0 4px 12px rgba(46, 125, 50, 0.3); transition: all 0.2s; }
        .btn:hover { background: linear-gradient(135deg, #388e3c, #43a047); transform: translateY(-2px); box-shadow: 0 6px 16px rgba(46, 125, 50, 0.4); }
        .btn-green { background: linear-gradient(135deg, #2e7d32, #388e3c); color: white; box-shadow: 0 4px 12px rgba(46, 125, 50, 0.3); }
        .btn-green:hover { background: linear-gradient(135deg, #388e3c, #43a047); transform: translateY(-2px); box-shadow: 0 6px 16px rgba(46, 125, 50, 0.4); }
        .table-section { flex: 1; }
        table { width: 100%; background: white; border-radius: 12px; overflow: hidden; box-shadow: 0 3px 12px rgba(0,0,0,0.08); }
        th { background: #1a237e; color: white; padding: 12px 16px; text-align: left; font-size: 13px; font-weight: 600; }
        td { padding: 12px 16px; border-bottom: 1px solid #f0f0f0; font-size: 13px; color: #555; }
        tr:last-child td { border-bottom: none; }
        .badge-blood { background: #e3f2fd; color: #1565c0; padding: 3px 10px; border-radius: 12px; font-size: 11px; font-weight: 600; }
        .badge-imaging { background: #fce4ec; color: #c62828; padding: 3px 10px; border-radius: 12px; font-size: 11px; font-weight: 600; }
        .actions a { color: #1a237e; text-decoration: none; font-size: 13px; margin-right: 12px; }
        .actions a:hover { text-decoration: underline; }
        .actions .del { color: #c62828; }
        input[type="hidden"] { display: none; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <!-- BANNER -->
    <div style="width: 100%; height: 280px; background: linear-gradient(135deg, #1a237e 0%, #283593 100%); overflow: hidden;">
        <img src="${pageContext.request.contextPath}/images/banners/banner-appointments.png" alt="Tests Banner" style="width: 100%; height: 100%; object-fit: cover;" onerror="this.style.display='none'; this.parentElement.style.background='linear-gradient(135deg, #1a237e 0%, #283593 100%)'">
    </div>

    <div class="page">
        <div class="page-header">
            <h2>🧪 Manage Diagnostic Tests</h2>
        </div>

        <div class="two-col">

            <!-- ADD / EDIT FORM -->
            <div class="form-section">
                <c:choose>
                    <c:when test="${test != null && test.testId != 0}">
                        <h3>✏️ Edit Test</h3>
                        <form action="${pageContext.request.contextPath}/admin/tests/update" method="POST" onsubmit="return validateTestForm()">
                            <input type="hidden" name="testId" value="${test.testId}">
                            <div class="form-group">
                                <label>Test Name</label>
                                <input type="text" id="testName" name="testName" value="${test.testName}" pattern="[A-Za-z\s]+" title="❌ Only alphabetic characters and spaces are allowed - NO numbers!" required>
                            </div>
                            <div class="form-group">
                                <label>Test Type</label>
                                <select name="testType">
                                    <option value="BLOOD" <c:if test="${test.testType == 'BLOOD'}">selected</c:if>>Blood</option>
                                    <option value="IMAGING" <c:if test="${test.testType == 'IMAGING'}">selected</c:if>>Imaging</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label>Description</label>
                                <textarea name="description" placeholder="Brief description&#10;Multiple lines welcome">${test.description}</textarea>
                            </div>
                            <div class="form-group">
                                <label>Price (₹)</label>
                                <input type="number" id="price" name="price" value="${test.price}" step="0.01" required>
                            </div>
                            <div class="form-group">
                                <label>
                                    <input type="checkbox" name="activeStatus" value="true" <c:if test="${test.activeStatus}">checked</c:if> style="width:auto; margin-right:8px;">
                                    Active
                                </label>
                            </div>
                            <button type="submit" class="btn btn-green">Update Test</button>
                            <a href="${pageContext.request.contextPath}/admin/tests" style="display:block; text-align:center; margin-top:10px; color:#888; font-size:13px; text-decoration:none;">Cancel</a>
                        </form>
                    </c:when>
                    <c:otherwise>
                        <h3>➕ Add New Test</h3>
                        <form action="${pageContext.request.contextPath}/admin/tests/add" method="POST" onsubmit="return validateTestForm()">
                            <div class="form-group">
                                <label>Test Name</label>
                                <input type="text" id="testName" name="testName" placeholder="e.g. MRI Brain" pattern="[A-Za-z\s]+" title="❌ Only alphabetic characters and spaces are allowed - NO numbers!" required>
                            </div>
                            <div class="form-group">
                                <label>Test Type</label>
                                <select name="testType">
                                    <option value="BLOOD">Blood</option>
                                    <option value="IMAGING">Imaging</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label>Description</label>
                                <textarea name="description" placeholder="Brief description&#10;Multiple lines welcome"></textarea>
                            </div>
                            <div class="form-group">
                                <label>Price (₹)</label>
                                <input type="number" id="price" name="price" placeholder="500" step="0.01" required>
                            </div>
                            <button type="submit" class="btn">Add Test</button>
                        </form>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- TESTS TABLE -->
            <div class="table-section">
                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Test Name</th>
                            <th>Type</th>
                            <th>Price</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:set var="i" value="1" />
                        <c:forEach var="t" items="${tests}">
                            <tr>
                                <td>${i}</td>
                                <td><b>${t.testName}</b></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${t.testType == 'BLOOD'}"><span class="badge-blood">Blood</span></c:when>
                                        <c:when test="${t.testType == 'IMAGING'}"><span class="badge-imaging">Imaging</span></c:when>
                                    </c:choose>
                                </td>
                                <td>₹${t.price}</td>
                                <td>${t.activeStatus ? '✅ Active' : '❌ Inactive'}</td>
                                <td class="actions">
                                    <a href="${pageContext.request.contextPath}/admin/tests/edit/${t.testId}">✏️ Edit</a>
                                    <a href="${pageContext.request.contextPath}/admin/tests/delete/${t.testId}" class="del" onclick="return confirm('Delete this test?')">🗑️ Delete</a>
                                </td>
                            </tr>
                            <c:set var="i" value="${i + 1}" />
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script>
        function validateTestForm() {
            const testName = document.getElementById("testName").value.trim();
            const price = document.getElementById("price").value;

            // ✅ Validate test name
            if (!testName || testName.length < 2) {
                alert("❌ Test name must be at least 2 characters long");
                return false;
            }

            // ✅ Check if test name contains only alphabetic characters and spaces - NO NUMBERS!
            if (!/^[a-zA-Z\s]+$/.test(testName)) {
                alert("❌ ⚠️ ERROR: Test name can ONLY contain alphabetic characters and spaces.\n\n❌ NO NUMBERS allowed!\n❌ NO special characters allowed!");
                return false;
            }

            // Validate price
            if (!price || parseFloat(price) <= 0) {
                alert("❌ Test price must be greater than 0");
                return false;
            }

            return true;
        }

        // Add COMPLETE number blocking - prevent numbers from being entered at all
        document.addEventListener("DOMContentLoaded", function() {
            const testNameInputs = document.querySelectorAll("input[name='testName']");
            testNameInputs.forEach(function(input) {
                // Block number keys (0-9) and special characters completely on keypress
                input.addEventListener("keypress", function(e) {
                    const char = String.fromCharCode(e.which);
                    // Allow ONLY letters and space - BLOCK everything else including numbers
                    if (!/[a-zA-Z\s]/.test(char)) {
                        e.preventDefault();
                        return false;
                    }
                });
                
                // Remove any non-alphabetic characters that somehow got in (copy-paste protection)
                input.addEventListener("input", function() {
                    const original = this.value;
                    this.value = this.value.replace(/[^a-zA-Z\s]/g, "");
                    
                    // If value changed, show the user we blocked something
                    if (original !== this.value && original.length > this.value.length) {
                        // Silently remove invalid characters
                    }
                });
            });
        });
    </script>

</body>
</html>
