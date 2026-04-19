<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login – Labnex Diagnostics</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #0d1b6e 0%, #1a237e 50%, #1565c0 100%);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .login-wrap {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }
        .card {
            background: white;
            border-radius: 22px;
            padding: 44px 40px;
            width: 100%;
            max-width: 460px;
            box-shadow: 0 24px 60px rgba(0,0,0,0.28);
        }
        .brand {
            text-align: center;
            margin-bottom: 28px;
        }
        .brand-icon {
            width: 52px; height: 52px;
            background: linear-gradient(135deg, #1a237e, #1565c0);
            border-radius: 14px;
            display: flex; align-items: center; justify-content: center;
            font-size: 24px;
            margin: 0 auto 14px;
            box-shadow: 0 4px 14px rgba(26,35,126,0.3);
        }
        .brand h2 { color: #1a237e; font-size: 24px; font-weight: 800; margin-bottom: 4px; }
        .brand p { color: #888; font-size: 14px; }

        .role-selector { display: flex; gap: 10px; margin-bottom: 26px; }
        .role-btn {
            flex: 1;
            padding: 11px;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            text-align: center;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.2s;
            background: white;
            color: #666;
        }
        .role-btn:hover { border-color: #1a237e; color: #1a237e; }
        .role-btn.active {
            border-color: #1a237e;
            background: linear-gradient(135deg, #e8eaf6, #e3f2fd);
            color: #1a237e;
        }

        .form-group { margin-bottom: 18px; }
        .form-group label {
            display: block;
            margin-bottom: 7px;
            color: #444;
            font-size: 13.5px;
            font-weight: 600;
        }
        .input-wrap { position: relative; }
        .input-wrap input {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #e8e8e8;
            border-radius: 10px;
            font-size: 15px;
            outline: none;
            transition: border-color 0.2s, box-shadow 0.2s;
            font-family: inherit;
            color: #333;
        }
        .input-wrap input:focus {
            border-color: #1a237e;
            box-shadow: 0 0 0 3px rgba(26,35,126,0.08);
        }
        .eye-toggle {
            position: absolute;
            right: 14px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            font-size: 18px;
            color: #aaa;
            user-select: none;
            transition: color 0.15s;
        }
        .eye-toggle:hover { color: #1a237e; }

        /* BANNER STYLES */
        .banner-wrapper {
            background: linear-gradient(135deg, #1a237e 0%, #283593 50%, #1565c0 100%);
            padding: 40px 20px;
            text-align: center;
            color: white;
        }
        .banner-content {
            max-width: 600px;
            margin: 0 auto;
        }
        .banner-logo {
            width: 56px;
            height: 56px;
            background: rgba(255,255,255,0.2);
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            margin: 0 auto 16px;
            border: 2px solid rgba(255,255,255,0.3);
            box-shadow: 0 4px 16px rgba(26,35,126,0.3);
        }
        .banner-title {
            font-size: 28px;
            font-weight: 800;
            margin-bottom: 8px;
            background: linear-gradient(135deg, #ffffff 0%, #e1bee7 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        .banner-subtitle {
            font-size: 15px;
            color: #90caf9;
            font-weight: 500;
        }
        .banner-divider {
            width: 40px;
            height: 3px;
            background: rgba(255,255,255,0.3);
            border-radius: 2px;
            margin: 14px auto;
        }

        .eye-toggle:hover {
            color: #1a237e; 
            display: flex;
            justify-content: flex-end;
            margin-top: -8px;
            margin-bottom: 18px;
        }
        .forgot-row a {
            color: #1565c0;
            font-size: 13px;
            text-decoration: none;
            font-weight: 500;
        }
        .forgot-row a:hover { text-decoration: underline; }

        .btn {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #2e7d32, #388e3c);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s;
            font-family: inherit;
            letter-spacing: 0.3px;
            box-shadow: 0 4px 14px rgba(46, 125, 50, 0.25);
        }
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 22px rgba(46, 125, 50, 0.35);
        }
        .btn:active { transform: translateY(0); }

        .success-msg {
            background: #e8f5e9;
            color: #2e7d32;
            border: 1px solid #c8e6c9;
            padding: 12px 16px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 14px;
            text-align: center;
            font-weight: 500;
        }
        .error-msg {
            background: #ffebee;
            color: #c62828;
            border: 1px solid #ffcdd2;
            padding: 12px 16px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 14px;
            text-align: center;
            font-weight: 500;
        }

        .divider {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 22px 0 18px;
            color: #ccc;
            font-size: 13px;
        }
        .divider::before, .divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: #eee;
        }

        .register-link {
            text-align: center;
            font-size: 14px;
            color: #888;
        }
        .register-link a {
            color: #1a237e;
            text-decoration: none;
            font-weight: 700;
        }
        .register-link a:hover { text-decoration: underline; }
        input[type="hidden"] { display: none; }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <!-- BANNER -->
    <div class="banner-wrapper">
        <div class="banner-content">
            <div class="banner-logo">🔐</div>
            <h1 class="banner-title">Labnex Diagnostics</h1>
            <div class="banner-divider"></div>
            <p class="banner-subtitle">Secure Login to Your Account</p>
        </div>
    </div>

    <div class="login-wrap">
        <div class="card">
            <div class="brand">
                <div class="brand-icon">🏥</div>
                <h2>Welcome Back</h2>
                <p>Sign in to your Labnex account</p>
            </div>

            <!-- SUCCESS MESSAGE -->
            <c:if test="${not empty message}">
                <div class="success-msg">✅ ${message}</div>
            </c:if>

            <!-- ERROR MESSAGE -->
            <c:if test="${not empty errorMessage}">
                <div class="error-msg">⚠️ ${errorMessage}</div>
            </c:if>

            <!-- ROLE SELECTOR -->
            <div class="role-selector">
                <div class="role-btn active" id="patientBtn" onclick="selectRole('PATIENT')">
                    👤 Patient
                </div>
                <div class="role-btn" id="adminBtn" onclick="selectRole('ADMIN')">
                    👨‍💼 Admin
                </div>
            </div>

            <!-- LOGIN FORM -->
            <form action="${pageContext.request.contextPath}/login" method="POST">
                <input type="hidden" name="role" id="roleField" value="PATIENT">

                <div class="form-group">
                    <label>Email Address</label>
                    <div class="input-wrap">
                        <input type="email" name="email" placeholder="your@email.com" required autocomplete="email">
                    </div>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <div class="input-wrap">
                        <input type="password" name="password" id="passwordField" placeholder="Enter your password" required autocomplete="current-password">
                        <span class="eye-toggle" onclick="togglePassword()" id="eyeIcon" title="Show/hide password">👁</span>
                    </div>
                </div>

                <div class="forgot-row">
                    <a href="${pageContext.request.contextPath}/forgotPassword">Forgot password?</a>
                </div>

                <button type="submit" class="btn">Login →</button>
            </form>

            <div class="divider">or</div>

            <div class="register-link">
                <p>Don't have an account? <a href="${pageContext.request.contextPath}/register">Register for free</a></p>
            </div>
        </div>
    </div>

    <script>
        function selectRole(role) {
            document.getElementById('roleField').value = role;
            document.getElementById('patientBtn').className = (role === 'PATIENT') ? 'role-btn active' : 'role-btn';
            document.getElementById('adminBtn').className   = (role === 'ADMIN')   ? 'role-btn active' : 'role-btn';
        }
        function togglePassword() {
            const f = document.getElementById('passwordField');
            const e = document.getElementById('eyeIcon');
            if (f.type === 'password') {
                f.type = 'text';
                e.textContent = '';
            } else {
                f.type = 'password';
                e.textContent = '';
            }
        }
    </script>

</body>
</html>
