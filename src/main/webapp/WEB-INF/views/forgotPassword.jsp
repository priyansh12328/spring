<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Forgot Password - Labnex</title>
    <jsp:include page="header.jsp"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>

<div class="container d-flex align-items-center justify-content-center min-vh-100">
    <div class="row w-100 justify-content-center">
        <div class="col-md-5 col-lg-4">
            <div class="card card-glass shadow animate-fade-in">
                <div class="card-body p-4 p-md-5">
                    <h2 class="text-center fw-bold mb-4">Forgot Password?</h2>
                    <p class="text-center text-muted mb-4">Enter your registered email address or mobile number. We'll send you a verification code.</p>
                    
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger text-center mb-3">${error}</div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/forgot-password" method="post" class="needs-validation" novalidate>
                        <div class="mb-4">
                            <label for="contact" class="form-label fw-bold">Email / Mobile</label>
                            <input type="text" class="form-control" id="contact" name="contact" placeholder="name@example.com or 98765xxxxx" required>
                            <div class="invalid-feedback">Please provide your registered contact info.</div>
                        </div>
                        <button type="submit" class="btn btn-primary-gradient w-100">
                            Send Reset Link
                        </button>
                    </form>
                    
                    <div class="text-center mt-4">
                        <a href="${pageContext.request.contextPath}/login" class="text-decoration-none text-muted">
                            <i class="bi bi-arrow-left"></i> Back to Login
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>