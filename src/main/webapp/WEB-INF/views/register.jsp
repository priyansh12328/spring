<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register – Labnex Diagnostics</title>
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
        .reg-wrap {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 20px;
        }
        .card {
            background: white;
            border-radius: 22px;
            padding: 40px 38px;
            width: 100%;
            max-width: 520px;
            box-shadow: 0 24px 60px rgba(0,0,0,0.28);
        }
        .brand { text-align: center; margin-bottom: 26px; }
        .brand-icon {
            width: 48px; height: 48px;
            background: linear-gradient(135deg, #2e7d32, #388e3c);
            border-radius: 14px;
            display: flex; align-items: center; justify-content: center;
            font-size: 22px;
            margin: 0 auto 12px;
            box-shadow: 0 4px 14px rgba(46,125,50,0.3);
        }
        .brand h2 { color: #1a237e; font-size: 22px; font-weight: 800; margin-bottom: 4px; }
        .brand p { color: #888; font-size: 13.5px; }

        .form-row { display: flex; gap: 14px; }
        .form-row .form-group { flex: 1; }
        .form-group { margin-bottom: 16px; }
        .form-group label {
            display: block;
            margin-bottom: 6px;
            color: #444;
            font-size: 13px;
            font-weight: 600;
        }
        .form-group input,
        .form-group select {
            width: 100%;
            padding: 11px 14px;
            border: 2px solid #e8e8e8;
            border-radius: 10px;
            font-size: 14px;
            outline: none;
            transition: border-color 0.2s, box-shadow 0.2s;
            background: white;
            font-family: inherit;
            color: #333;
        }
        .form-group input:focus,
        .form-group select:focus {
            border-color: #2e7d32;
            box-shadow: 0 0 0 3px rgba(46,125,50,0.08);
        }

        /* Password field with eye toggle */
        .input-wrap { position: relative; }
        .eye-toggle {
            position: absolute;
            right: 12px; top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            font-size: 17px;
            color: #aaa;
            user-select: none;
        }
        .eye-toggle:hover { color: #2e7d32; }

        /* Password strength bar */
        .strength-bar-wrap { margin-top: 6px; }
        .strength-bar-bg {
            width: 100%; height: 4px;
            background: #eee;
            border-radius: 4px;
            overflow: hidden;
        }
        .strength-bar-fill {
            height: 100%;
            width: 0%;
            border-radius: 4px;
            transition: width 0.3s, background 0.3s;
        }
        .strength-label {
            font-size: 11px;
            font-weight: 600;
            margin-top: 4px;
            color: #aaa;
        }

        .btn {
            width: 100%;
            padding: 13px;
            background: linear-gradient(135deg, #2e7d32, #388e3c);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s;
            margin-top: 6px;
            font-family: inherit;
        }
        .btn:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(46,125,50,0.35);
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

        .login-link {
            text-align: center;
            margin-top: 18px;
            font-size: 14px;
            color: #888;
        }
        .login-link a {
            color: #1a237e;
            text-decoration: none;
            font-weight: 700;
        }
        .login-link a:hover { text-decoration: underline; }

        /* BANNER STYLES */
        .banner-wrapper {
            background: linear-gradient(135deg, #2e7d32 0%, #388e3c 50%, #43a047 100%);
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
            box-shadow: 0 4px 16px rgba(46,125,50,0.3);
        }
        .banner-title {
            font-size: 28px;
            font-weight: 800;
            margin-bottom: 8px;
            background: linear-gradient(135deg, #ffffff 0%, #f1f8e9 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        .banner-subtitle {
            font-size: 15px;
            color: #c8e6c9;
            font-weight: 500;
        }
        .banner-divider {
            width: 40px;
            height: 3px;
            background: rgba(255,255,255,0.3);
            border-radius: 2px;
            margin: 14px auto;
        }

        @media(max-width: 480px) {
            .form-row { flex-direction: column; }
            .card { padding: 30px 22px; }
        }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <!-- BANNER -->
    <div class="banner-wrapper">
        <div class="banner-content">
            <div class="banner-logo">✨</div>
            <h1 class="banner-title">Join Labnex Diagnostics</h1>
            <div class="banner-divider"></div>
            <p class="banner-subtitle">Create Your Account & Book Tests Online</p>
        </div>
    </div>

    <div class="reg-wrap">
        <div class="card">
            <div class="brand">
                <div class="brand-icon">👤</div>
                <h2>Create Account</h2>
                <p>Register as a patient at Labnex Diagnostics</p>
            </div>

            <!-- ERROR MESSAGE -->
            <c:if test="${not empty errorMessage}">
                <div class="error-msg">⚠️ ${errorMessage}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/register" method="POST" novalidate>

                <div class="form-row">
                    <div class="form-group">
                        <label>Full Name</label>
                        <input type="text" name="name" placeholder="Rahul Sharma" required autocomplete="name">
                    </div>
                    <div class="form-group">
                        <label>Age</label>
                        <input type="number" name="age" placeholder="25" min="1" max="150" required>
                    </div>
                </div>

                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" placeholder="rahul@email.com" required autocomplete="email">
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <div class="input-wrap">
                        <input type="password" name="password" id="regPassword"
                               placeholder="Create a strong password (min 6 chars)"
                               minlength="6" required autocomplete="new-password"
                               oninput="checkStrength(this.value)">
                        <span class="eye-toggle" onclick="toggleRegPassword()" id="regEye">👁</span>
                    </div>
                    <div class="strength-bar-wrap">
                        <div class="strength-bar-bg">
                            <div class="strength-bar-fill" id="strengthFill"></div>
                        </div>
                        <div class="strength-label" id="strengthLabel"></div>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Mobile Number</label>
                        <input type="text" name="mobile" placeholder="9876543210"
                               pattern="[0-9]{10}" maxlength="10" required autocomplete="tel">
                    </div>
                    <div class="form-group">
                        <label>Gender</label>
                        <select name="gender" required>
                            <option value="">Select Gender</option>
                            <option value="MALE">Male</option>
                            <option value="FEMALE">Female</option>
                            <option value="OTHER">Other</option>
                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <label>Address</label>
                    <input type="text" name="address" placeholder="123 Main Street, City" required autocomplete="street-address">
                </div>

                <button type="submit" class="btn">Create Account →</button>
            </form>

            <div class="login-link">
                <p>Already have an account? <a href="${pageContext.request.contextPath}/login">Login here</a></p>
            </div>
        </div>
    </div>

    <script>
        function toggleRegPassword() {
            const f = document.getElementById('regPassword');
            const e = document.getElementById('regEye');
            if (f.type === 'password') { f.type = 'text'; e.textContent = '🙈'; }
            else { f.type = 'password'; e.textContent = '👁'; }
        }

        function checkStrength(val) {
            const fill  = document.getElementById('strengthFill');
            const label = document.getElementById('strengthLabel');
            let score = 0;
            if (val.length >= 6) score++;
            if (val.length >= 10) score++;
            if (/[A-Z]/.test(val)) score++;
            if (/[0-9]/.test(val)) score++;
            if (/[^A-Za-z0-9]/.test(val)) score++;

            const levels = [
                { w: '0%',   c: '#eee',    t: '' },
                { w: '25%',  c: '#f44336', t: 'Weak' },
                { w: '50%',  c: '#ff9800', t: 'Fair' },
                { w: '75%',  c: '#fdd835', t: 'Good' },
                { w: '100%', c: '#4caf50', t: 'Strong 💪' }
            ];
            const lvl = val.length === 0 ? levels[0] : levels[Math.min(score, 4)];
            fill.style.width      = lvl.w;
            fill.style.background = lvl.c;
            label.textContent     = lvl.t;
            label.style.color     = lvl.c;
        }
    </script>

</body>
</html>
