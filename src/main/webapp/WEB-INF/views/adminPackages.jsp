<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Packages - Labnex Diagnostics</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f0f4f8; }
        .page { max-width: 1050px; margin: 0 auto; padding: 30px 20px; }
        .two-col { display: flex; gap: 25px; }
        .form-section { background: white; border-radius: 14px; padding: 28px; box-shadow: 0 3px 12px rgba(0,0,0,0.08); min-width: 340px; }
        .form-section h3 { color: #1a237e; margin-bottom: 18px; font-size: 18px; }
        .form-group { margin-bottom: 14px; }
        .form-group label { display: block; color: #555; font-size: 13px; font-weight: 600; margin-bottom: 5px; }
        .form-group input, .form-group select, .form-group textarea { width: 100%; padding: 10px 14px; border: 2px solid #e0e0e0; border-radius: 8px; font-size: 14px; outline: none; }
        .form-group textarea { resize: vertical; min-height: 80px; font-family: 'Segoe UI', Tahoma, sans-serif; }
        .form-group input:focus { border-color: #1a237e; }
        .tests-checkboxes { max-height: 180px; overflow-y: auto; border: 2px solid #e0e0e0; border-radius: 8px; padding: 10px 14px; }
        .tests-checkboxes label { display: flex; align-items: center; gap: 8px; padding: 6px 0; font-size: 13px; color: #555; cursor: pointer; }
        .tests-checkboxes label:hover { color: #1a237e; }
        .tests-checkboxes input[type="checkbox"] { width: auto; }
        .btn { padding: 11px 22px; background: linear-gradient(135deg, #2e7d32, #388e3c); color: white; border: none; border-radius: 8px; font-size: 14px; font-weight: bold; cursor: pointer; width: 100%; box-shadow: 0 4px 12px rgba(46, 125, 50, 0.3); transition: all 0.2s; }
        .btn:hover { background: linear-gradient(135deg, #388e3c, #43a047); transform: translateY(-2px); box-shadow: 0 6px 16px rgba(46, 125, 50, 0.4); }
        .table-section { flex: 1; }
        .page-header h2 { color: #1a237e; font-size: 24px; margin-bottom: 22px; }
        table { width: 100%; background: white; border-radius: 12px; overflow: hidden; box-shadow: 0 3px 12px rgba(0,0,0,0.08); }
        th { background: #1a237e; color: white; padding: 12px 16px; text-align: left; font-size: 13px; }
        td { padding: 12px 16px; border-bottom: 1px solid #f0f0f0; font-size: 13px; color: #555; }
        tr:last-child td { border-bottom: none; }
        .actions a { color: #c62828; text-decoration: none; font-size: 13px; }
        .actions a:hover { text-decoration: underline; }
        .test-tags { display: flex; flex-wrap: wrap; gap: 5px; }
        .test-tag { background: #e8eaf6; color: #3949ab; padding: 2px 8px; border-radius: 10px; font-size: 11px; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <!-- BANNER -->
    <div style="width: 100%; height: 280px; background: linear-gradient(135deg, #1a237e 0%, #283593 100%); overflow: hidden;">
        <img src="${pageContext.request.contextPath}/images/banners/banner-packages.png" alt="Packages Banner" style="width: 100%; height: 100%; object-fit: cover;" onerror="this.style.display='none'; this.parentElement.style.background='linear-gradient(135deg, #1a237e 0%, #283593 100%)'">
    </div>

    <div class="page">
        <div class="page-header">
            <h2>📦 Manage Packages</h2>
        </div>

        <!-- ERROR MESSAGE -->
        <c:if test="${not empty errorMessage}">
            <div style="background: #ffebee; border-left: 4px solid #c62828; color: #c62828; padding: 15px; margin-bottom: 20px; border-radius: 4px;">
                ${errorMessage}
            </div>
        </c:if>

        <div class="two-col">

            <!-- PACKAGE FORM (Create/Edit) -->
            <div class="form-section">
                <h3><c:if test="${null != editPackage}">✏️ Edit Package</c:if><c:if test="${null == editPackage}">➕ Create New Package</c:if></h3>
                
                <c:choose>
                    <c:when test="${null != editPackage}">
                        <!-- EDIT FORM -->
                        <form action="${pageContext.request.contextPath}/admin/packages/update" method="POST" onsubmit="return validatePackageForm()">
                            <input type="hidden" name="packageId" value="${editPackage.packageId}">
                            <input type="hidden" name="testIds" value="">
                            
                            <div class="form-group">
                                <label>Package Name <span style="color:red;">*</span></label>
                                <input type="text" name="packageName" id="packageName" placeholder="Full Body Checkup" value="${editPackage.packageName}" pattern="[A-Za-z][A-Za-z0-9\s]*" title="❌ Package name must start with a letter. Numbers and spaces allowed afterwards." required>
                            </div>
                            <div class="form-group">
                                <label>Description</label>
                                <textarea name="description" id="description" placeholder="Comprehensive health checkup&#10;Include test names separated by line breaks">${editPackage.description}</textarea>
                            </div>
                            <div class="form-group">
                                <label>Package Price (₹) <span style="color:red;">*</span></label>
                                <input type="number" name="price" id="price" placeholder="2500" step="0.01" min="1" value="${editPackage.price}" required>
                            </div>
                            <div class="form-group">
                                <label>Select Tests (optional)</label>
                                <div class="tests-checkboxes">
                                    <c:if test="${empty allTests}">
                                        <p style="color:#999; font-size:12px;">No tests available.</p>
                                    </c:if>
                                    <c:forEach var="t" items="${allTests}">
                                        <c:set var="isChecked" value="false"/>
                                        <c:forEach var="pt" items="${editPackage.packageTests}">
                                            <c:if test="${pt.diagnosticTest.testId == t.testId}">
                                                <c:set var="isChecked" value="true"/>
                                            </c:if>
                                        </c:forEach>
                                        <label>
                                            <input type="checkbox" name="testIds" value="${t.testId}" <c:if test="${isChecked}">checked</c:if>>
                                            ${t.testName} — ₹${t.price}
                                        </label>
                                    </c:forEach>
                                </div>
                            </div>
                            <button type="submit" class="btn">💾 Update Package</button>
                            <a href="${pageContext.request.contextPath}/admin/packages" style="display: inline-block; width: 100%; padding: 11px; margin-top: 10px; background: linear-gradient(135deg, #f57c00, #fb8c00); color: white; border: none; border-radius: 8px; font-size: 14px; font-weight: bold; text-align: center; text-decoration: none; box-shadow: 0 4px 12px rgba(245, 124, 0, 0.3); transition: all 0.2s;" onmouseover="this.style.boxShadow='0 6px 16px rgba(245, 124, 0, 0.4)'; this.style.transform='translateY(-2px)';" onmouseout="this.style.boxShadow='0 4px 12px rgba(245, 124, 0, 0.3)'; this.style.transform='translateY(0)';">🔙 Cancel</a>
                        </form>
                    </c:when>
                    <c:otherwise>
                        <!-- CREATE FORM -->
                        <form action="${pageContext.request.contextPath}/admin/packages/add" method="POST" onsubmit="return validatePackageForm()">
                            <input type="hidden" name="testIds" value="">
                            
                            <div class="form-group">
                                <label>Package Name <span style="color:red;">*</span></label>
                                <input type="text" name="packageName" id="packageName" placeholder="Full Body Checkup" pattern="[A-Za-z][A-Za-z0-9\s]*" title="❌ Package name must start with a letter. Numbers and spaces allowed afterwards." required>
                            </div>
                            <div class="form-group">
                                <label>Description</label>
                                <textarea name="description" id="description" placeholder="Comprehensive health checkup&#10;Include test names separated by line breaks"></textarea>
                            </div>
                            <div class="form-group">
                                <label>Package Price (₹) <span style="color:red;">*</span></label>
                                <input type="number" name="price" id="price" placeholder="2500" step="0.01" min="1" required>
                            </div>
                            <div class="form-group">
                                <label>Select Tests (optional - choose one or more)</label>
                                <div class="tests-checkboxes">
                                    <c:if test="${empty allTests}">
                                        <p style="color:#999; font-size:12px;">No tests available. Please create tests first.</p>
                                    </c:if>
                                    <c:forEach var="t" items="${allTests}">
                                        <label>
                                            <input type="checkbox" name="testIds" value="${t.testId}">
                                            ${t.testName} — ₹${t.price}
                                        </label>
                                    </c:forEach>
                                </div>
                            </div>
                            <button type="submit" class="btn">Create Package</button>
                        </form>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- PACKAGES TABLE -->
            <div class="table-section">
                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Package Name</th>
                            <th>Tests Included</th>
                            <th>Price</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:set var="i" value="1" />
                        <c:forEach var="pkg" items="${packages}">
                            <tr>
                                <td>${i}</td>
                                <td><b>${pkg.packageName}</b><br><span style="color:#999;font-size:12px;">${pkg.description}</span></td>
                                <td>
                                    <div class="test-tags">
                                        <c:choose>
                                            <c:when test="${not empty pkg.packageTests}">
                                                <c:forEach var="pt" items="${pkg.packageTests}">
                                                    <c:if test="${pt != null && pt.diagnosticTest != null}">
                                                        <span class="test-tag">${pt.diagnosticTest.testName}</span>
                                                    </c:if>
                                                </c:forEach>
                                            </c:when>
                                            <c:otherwise>
                                                <span style="color:#999; font-size:11px;">No tests linked</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </td>
                                <td><b style="color:#2e7d32;">₹${pkg.price}</b></td>
                                <td class="actions" style="display: flex; gap: 5px;">
                                    <a href="${pageContext.request.contextPath}/admin/packages/edit/${pkg.packageId}" style="color: #1a237e; text-decoration: none; font-size: 13px; padding: 4px 8px; background: #e3f2fd; border-radius: 4px; display: inline-block;">✏️ Edit</a>
                                    <a href="${pageContext.request.contextPath}/admin/packages/delete/${pkg.packageId}" onclick="return confirm('❌ Delete this package? This action cannot be undone.')" style="color: #c62828; text-decoration: none; font-size: 13px; padding: 4px 8px; background: #ffebee; border-radius: 4px; display: inline-block;">🗑️ Delete</a>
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
        function validatePackageForm() {
            const packageName = document.getElementById("packageName").value.trim();
            const price = document.getElementById("price").value;

            // ✅ Validate package name
            if (!packageName || packageName.length < 3) {
                alert("❌ Package name must be at least 3 characters long");
                return false;
            }

            // ✅ Check if package name contains only alphabetic characters and spaces - NO NUMBERS!
            if (!/^[a-zA-Z\s]+$/.test(packageName)) {
                alert("❌ ⚠️ ERROR: Package name can ONLY contain alphabetic characters and spaces.\n\n❌ NO NUMBERS allowed!\n❌ NO special characters allowed!");
                return false;
            }

            // Validate price
            if (!price || parseFloat(price) <= 0) {
                alert("❌ Package price must be greater than 0");
                return false;
            }

            return true;
        }

        // Add COMPLETE number blocking - prevent numbers from being entered at all
        document.addEventListener("DOMContentLoaded", function() {
            const packageNameInput = document.getElementById("packageName");
            if (packageNameInput) {
                // Block number keys (0-9) and special characters completely on keypress
                packageNameInput.addEventListener("keypress", function(e) {
                    const char = String.fromCharCode(e.which);
                    // Allow ONLY letters and space - BLOCK everything else including numbers
                    if (!/[a-zA-Z\s]/.test(char)) {
                        e.preventDefault();
                        return false;
                    }
                });
                
                // Remove any non-alphabetic characters that somehow got in (copy-paste protection)
                packageNameInput.addEventListener("input", function() {
                    const original = this.value;
                    this.value = this.value.replace(/[^a-zA-Z\s]/g, "");
                    
                    // If value changed, show the user we blocked something
                    if (original !== this.value && original.length > this.value.length) {
                        // Silently remove invalid characters
                    }
                });
            }
        });
    </script>

</body>
</html>
