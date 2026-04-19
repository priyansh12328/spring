<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Reset Password - Labnex</title>
    <jsp:include page="header.jsp"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>

<div class="container d-flex align-items-center justify-content-center min-vh-100">
    <div class="card card-glass shadow p-4 animate-fade-in" style="max-width: 450px;">
        <div class="card-body">
            <h3 class="fw-bold mb-3 text-center">Set New Password</h3>
            <p class="text-muted text-center mb-4">Please verify your details and create a strong password.</p>

            <form action="${pageContext.request.contextPath}/reset-password-process" method="post" id="resetPasswordForm">
                
                <!-- Hidden Token/OTP Field -->
                <input type="hidden" name="token" value="${token}">
                
                <div class="mb-3">
                    <label class="form-label">New Password</label>
                    <input type="password" name="password" id="newPassword" class="form-control" required minlength="8">
                    <div class="form-text">Min 8 chars, 1 uppercase, 1 special char.</div>
                </div>

                <div class="mb-4">
                    <label class="form-label">Confirm Password</label>
                    <input type="password" id="confirmPassword" class="form-control" required>
                    <small id="passwordError" class="text-danger fw-bold" style="display:none;"></small>
                </div>

                <button type="submit" class="btn btn-primary-gradient w-100">
                    Update Password
                </button>
            </form>
        </div>
    </div>
</div>
<script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>