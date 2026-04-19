<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!-- Navbar CSS Class handles Glassmorphism -->
<nav class="navbar navbar-expand-lg navbar-custom sticky-top">
    <div class="container">
        
        <!-- Brand / Logo -->
        <a class="navbar-brand fw-bold text-primary d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/">
            <img src="${pageContext.request.contextPath}/images/logo/labnex-logo.png" alt="Labnex Logo" style="height: 40px; width: auto;"> 
            <span>Labnex Diagnostics</span>
        </a>

        <!-- Mobile Toggle Button -->
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#labnexNavbar">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Navbar Links -->
        <div class="collapse navbar-collapse" id="labnexNavbar">
            <ul class="navbar-nav ms-auto align-items-center gap-2">

                <!-- 1. GUEST LINKS (If not logged in) -->
                <c:if test="${empty sessionScope.userRole}">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/#packages">Packages</a>
                    </li>
                    <li class="nav-item ms-lg-3">
                        <a class="btn btn-outline-primary px-4 rounded-pill" href="${pageContext.request.contextPath}/login">Login</a>
                    </li>
                    <li class="nav-item">
                        <a class="btn btn-primary-gradient px-4 rounded-pill" href="${pageContext.request.contextPath}/register">Register</a>
                    </li>
                </c:if>

                <!-- 2. ADMIN LINKS -->
                <c:if test="${sessionScope.userRole == 'ADMIN'}">
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/admin/appointments">Appointments</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/admin/tests">Tests</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/admin/packages">Packages</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/admin/patients">Patients</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/admin/reports">Reports</a></li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                            <i class="bi bi-person-circle fs-5"></i> Admin
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end border-0 shadow">
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/logout">Logout</a></li>
                        </ul>
                    </li>
                </c:if>

                <!-- 3. PATIENT LINKS -->
                <c:if test="${sessionScope.userRole == 'PATIENT'}">
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/patient/dashboard">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/appointment/book">Book Test</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/patient/myAppointments">My History</a></li>
                    
                    <!-- User Dropdown -->
                    <li class="nav-item dropdown ms-lg-3">
                        <a class="nav-link dropdown-toggle d-flex align-items-center gap-2" href="#" data-bs-toggle="dropdown">
                            <div class="profile-avatar-sm rounded-circle bg-primary text-white d-flex justify-content-center align-items-center" style="width: 32px; height: 32px; font-size: 14px;">
                                ${not empty sessionScope.patientName ? sessionScope.patientName.charAt(0) : 'U'}
                            </div>
                            <span class="d-none d-lg-block">${sessionScope.patientName}</span>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end border-0 shadow animate-fade-in">
                            <li>
                                <a class="dropdown-item" href="${pageContext.request.contextPath}/patient/profile">
                                    <i class="bi bi-person me-2"></i> My Profile
                                </a>
                            </li>
                            <li><hr class="dropdown-divider"></li>
                            <li>
                                <a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logout">
                                    <i class="bi bi-box-arrow-right me-2"></i> Logout
                                </a>
                            </li>
                        </ul>
                    </li>
                </c:if>
                
            </ul>
        </div>
    </div>
</nav>