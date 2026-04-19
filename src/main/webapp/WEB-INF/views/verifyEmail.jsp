<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Email Verification - LabNex Diagnostics</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.1.3/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        .verification-container {
            background: white;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
            padding: 40px;
            max-width: 500px;
            width: 100%;
        }
        .verification-header {
            text-align: center;
            margin-bottom: 30px;
        }
        .verification-header h2 {
            color: #333;
            font-weight: bold;
            margin-bottom: 10px;
            font-size: 28px;
        }
        .verification-header p {
            color: #666;
            font-size: 14px;
        }
        .email-icon {
            font-size: 60px;
            color: #667eea;
            margin-bottom: 20px;
        }
        .alert {
            margin-bottom: 20px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            font-weight: bold;
            color: #333;
            margin-bottom: 8px;
        }
        .form-group input {
            border-radius: 5px;
            border: 2px solid #ddd;
            padding: 12px 15px;
            font-size: 20px;
            letter-spacing: 5px;
            text-align: center;
            transition: border-color 0.3s;
        }
        .form-group input:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
            outline: none;
        }
        .verify-btn {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 5px;
            font-weight: bold;
            font-size: 16px;
            cursor: pointer;
            transition: transform 0.3s;
        }
        .verify-btn:hover {
            transform: translateY(-2px);
        }
        .verify-btn:active {
            transform: translateY(0px);
        }
        .resend-link {
            text-align: center;
            margin-top: 20px;
        }
        .resend-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
        }
        .resend-link a:hover {
            text-decoration: underline;
        }
        .info-box {
            background: #e3f2fd;
            border-left: 4px solid #667eea;
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 5px;
            font-size: 13px;
            color: #1565c0;
        }
        .info-box strong {
            display: block;
            margin-bottom: 8px;
        }
        .timer {
            font-size: 12px;
            color: #999;
            text-align: center;
            margin-top: 10px;
        }
    </style>
</head>
<body>
<div class="verification-container">
    <div class="verification-header">
        <i class="fas fa-envelope email-icon"></i>
        <h2>Email Verification</h2>
        <p>Enter the 6-digit code sent to your email</p>
    </div>

    <!-- Success Message -->
    <c:if test="${not empty message}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fas fa-check-circle"></i> ${message}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- Error Message -->
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="fas fa-exclamation-circle"></i> ${errorMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="info-box">
        <strong><i class="fas fa-info-circle"></i> How to Verify:</strong>
        <ol style="margin: 0; padding-left: 20px;">
            <li>Check your email inbox</li>
            <li>Find the 6-digit code</li>
            <li>Enter it below and click Verify</li>
        </ol>
    </div>

    <!-- Form to enter verification code -->
    <form action="${pageContext.request.contextPath}/verify-email-code" method="post" id="verifyForm">
        <div class="form-group">
            <label for="verificationCode">
                <i class="fas fa-hashtag"></i> Enter 6-Digit Code
            </label>
            <input type="text" 
                   class="form-control" 
                   id="verificationCode" 
                   name="verificationCode" 
                   placeholder="000000"
                   maxlength="6"
                   inputmode="numeric"
                   pattern="[0-9]{6}"
                   required
                   autocomplete="off">
        </div>

        <button type="submit" class="verify-btn">
            <i class="fas fa-check"></i> Verify Code
        </button>
    </form>

    <div class="resend-link">
        <p style="margin: 20px 0 15px 0; color: #666; font-size: 14px;">
            Didn't receive the code? 
            <a href="${pageContext.request.contextPath}/resend-verification-code">
                <i class="fas fa-redo"></i> Resend Code
            </a>
        </p>
    </div>

    <div class="timer">
        <i class="fas fa-clock"></i> Code is valid for 30 minutes
    </div>

    <hr style="margin: 25px 0;">

    <div style="text-align: center; color: #999; font-size: 12px;">
        <p>After verifying your email, you'll be able to login and access your patient dashboard.</p>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.1.3/js/bootstrap.bundle.min.js"></script>
<script>
    // Allow only digits
    document.getElementById('verificationCode').addEventListener('input', function(e) {
        e.target.value = e.target.value.replace(/[^0-9]/g, '');
    });

    // Auto-submit when 6 digits entered
    document.getElementById('verificationCode').addEventListener('input', function(e) {
        if (e.target.value.length === 6) {
            console.log('Auto-submitting form with code: ' + e.target.value);
            // Uncomment below to auto-submit
            // document.getElementById('verifyForm').submit();
        }
    });
</script>
</body>
</html>
