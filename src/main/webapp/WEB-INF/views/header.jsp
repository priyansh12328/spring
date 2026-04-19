<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!-- Bootstrap 5 CSS & Icons (must be outside nav) -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

<style>
    .labnex-nav {
        background: linear-gradient(135deg, #4a148c 0%, #6a1b9a 60%, #7b1fa2 100%);
        padding: 0 32px;
        height: 64px;
        display: flex;
        align-items: center;
        justify-content: space-between;
        box-shadow: 0 2px 16px rgba(74, 20, 140, 0.35);
        position: sticky;
        top: 0;
        z-index: 1000;
        font-family: 'Inter', 'Segoe UI', sans-serif;
    }
    .nav-brand {
        color: white;
        text-decoration: none;
        font-size: 22px;
        font-weight: 900;
        letter-spacing: 0.5px;
        display: flex;
        align-items: center;
        gap: 10px;
        transition: opacity 0.2s;
        background: linear-gradient(135deg, #ffffff 0%, #e1bee7 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }
    .nav-brand:hover { opacity: 0.9; }
    .nav-brand .brand-icon {
        width: 36px; height: 36px;
        background: rgba(255,255,255,0.2);
        border-radius: 10px;
        display: flex; align-items: center; justify-content: center;
        font-size: 20px;
        border: 1px solid rgba(255,255,255,0.3);
    }
    .nav-links {
        display: flex;
        align-items: center;
        gap: 4px;
    }
    .nav-link-item {
        color: #f3e5f5;
        text-decoration: none;
        font-size: 13.5px;
        font-weight: 500;
        padding: 6px 13px;
        border-radius: 8px;
        transition: all 0.18s;
        position: relative;
    }
    .nav-link-item:hover {
        color: white;
        background: rgba(255,255,255,0.15);
    }
    .nav-user {
        color: #ce93d8;
        font-size: 13px;
        font-weight: 600;
        padding: 6px 12px;
        background: rgba(206, 147, 216, 0.15);
        border: 1px solid rgba(206, 147, 216, 0.3);
        border-radius: 20px;
        display: flex; align-items: center; gap: 5px;
    }
    .nav-logout {
        color: #ef9a9a !important;
    }
    .nav-logout:hover {
        background: rgba(244, 67, 54, 0.12) !important;
        color: #ef5350 !important;
    }
    .nav-btn-register {
        background: linear-gradient(135deg, #9c27b0, #7b1fa2);
        color: white !important;
        font-size: 13px;
        font-weight: 600;
        padding: 8px 18px;
        border-radius: 20px;
        text-decoration: none;
        transition: all 0.2s;
        box-shadow: 0 2px 8px rgba(156, 39, 176, 0.3);
    }
    .nav-btn-register:hover {
        transform: translateY(-1px);
        box-shadow: 0 4px 12px rgba(156, 39, 176, 0.4);
        color: white !important;
    }
    .nav-btn-login {
        background: rgba(255,255,255,0.1);
        color: white !important;
        font-size: 13px;
        font-weight: 600;
        padding: 7px 18px;
        border-radius: 20px;
        text-decoration: none;
        border: 1.5px solid rgba(255,255,255,0.3);
        transition: all 0.2s;
    }
    .nav-btn-login:hover {
        background: rgba(255,255,255,0.18);
        color: white !important;
    }
    @media(max-width: 768px) {
        .labnex-nav { padding: 0 16px; }
        .nav-link-item { font-size: 12px; padding: 5px 8px; }
        .nav-links { gap: 2px; }
    }
</style>

<nav class="labnex-nav">

    <!-- LOGO -->
    <a href="${pageContext.request.contextPath}/" class="nav-brand">
        <div class="brand-icon"></div>
        Labnex Diagnostics
    </a>

    <!-- NAVIGATION LINKS -->
    <div class="nav-links">

        <!-- PATIENT LINKS -->
        <c:if test="${sessionScope.userRole == 'PATIENT'}">
            <a href="${pageContext.request.contextPath}/patient/dashboard"      class="nav-link-item">Dashboard</a>
            <a href="${pageContext.request.contextPath}/patient/packages"       class="nav-link-item">Packages</a>
            <a href="${pageContext.request.contextPath}/appointment/book"       class="nav-link-item">Book Test</a>
            <a href="${pageContext.request.contextPath}/patient/myAppointments" class="nav-link-item">My Appointments</a>
            <a href="${pageContext.request.contextPath}/patient/reports"        class="nav-link-item">Reports</a>
            <span class="nav-user"> ${sessionScope.patientName}</span>
            <a href="${pageContext.request.contextPath}/logout" class="nav-link-item nav-logout">Logout</a>
        </c:if>

        <!-- ADMIN LINKS -->
        <c:if test="${sessionScope.userRole == 'ADMIN'}">
            <a href="${pageContext.request.contextPath}/admin/dashboard"     class="nav-link-item">Dashboard</a>
            <a href="${pageContext.request.contextPath}/admin/tests"         class="nav-link-item">Tests</a>
            <a href="${pageContext.request.contextPath}/admin/packages"      class="nav-link-item">Packages</a>
            <a href="${pageContext.request.contextPath}/admin/appointments"  class="nav-link-item">Appointments</a>
            <a href="${pageContext.request.contextPath}/admin/reports"       class="nav-link-item">Reports</a>
            <a href="${pageContext.request.contextPath}/admin/patients"      class="nav-link-item">Patients</a>
            <span class="nav-user"> ${sessionScope.adminName}</span>
            <a href="${pageContext.request.contextPath}/logout" class="nav-link-item nav-logout">Logout</a>
        </c:if>

        <!-- NOT LOGGED IN -->
        <c:if test="${sessionScope.userRole == null}">
            <a href="${pageContext.request.contextPath}/register" class="nav-btn-register">Register Free</a>
            <a href="${pageContext.request.contextPath}/login"    class="nav-btn-login" style="margin-left:8px;">Login</a>
        </c:if>
    </div>

</nav>
