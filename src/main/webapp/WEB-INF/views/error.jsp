<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Error – Labnex Diagnostics</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #f0f4ff 0%, #e8eaf6 100%);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }
        .error-card {
            background: white;
            border-radius: 24px;
            padding: 60px 50px;
            max-width: 540px;
            width: 100%;
            text-align: center;
            box-shadow: 0 20px 60px rgba(26,35,126,0.12);
        }
        .error-icon {
            font-size: 80px;
            margin-bottom: 20px;
            animation: wobble 2s ease infinite;
        }
        @keyframes wobble {
            0%, 100% { transform: rotate(0deg); }
            20% { transform: rotate(-8deg); }
            40% { transform: rotate(8deg); }
            60% { transform: rotate(-4deg); }
            80% { transform: rotate(4deg); }
        }
        .error-code {
            font-size: 80px;
            font-weight: 800;
            color: #e8eaf6;
            line-height: 1;
            margin-bottom: 8px;
            letter-spacing: -3px;
        }
        h1 {
            font-size: 24px;
            font-weight: 800;
            color: #1a237e;
            margin-bottom: 12px;
        }
        p.desc {
            color: #777;
            font-size: 15px;
            line-height: 1.7;
            margin-bottom: 28px;
        }
        /* Error detail box (only shown if exception exists – useful for dev) */
        .err-detail {
            background: #fff8f8;
            border: 1px solid #ffcdd2;
            border-radius: 10px;
            padding: 14px 18px;
            margin-bottom: 28px;
            text-align: left;
        }
        .err-detail strong { color: #c62828; font-size: 13px; }
        .err-detail span   { color: #666; font-size: 13px; display: block; margin-top: 4px; word-break: break-word; }

        .btn-row {
            display: flex;
            gap: 12px;
            justify-content: center;
            flex-wrap: wrap;
        }
        .btn-back {
            padding: 12px 28px;
            background: white;
            color: #1a237e;
            border: 2px solid #c5cae9;
            border-radius: 12px;
            font-size: 15px;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.2s;
            font-family: inherit;
        }
        .btn-back:hover {
            background: #e8eaf6;
            border-color: #1a237e;
            color: #1a237e;
        }
        .btn-home {
            padding: 12px 28px;
            background: linear-gradient(135deg, #1a237e, #1565c0);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 15px;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.2s;
            font-family: inherit;
            box-shadow: 0 4px 14px rgba(26,35,126,0.3);
        }
        .btn-home:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(26,35,126,0.4);
            color: white;
        }
        .brand-footer {
            margin-top: 32px;
            font-size: 13px;
            color: #bbb;
        }
        .brand-footer a { color: #90a4ae; text-decoration: none; }
        .brand-footer a:hover { text-decoration: underline; }
    </style>
</head>
<body>

    <div class="error-card">
        <div class="error-icon"></div>
        <div class="error-code">500</div>
        <h1>Something went wrong!</h1>
        <p class="desc">We encountered an unexpected error while processing your request.<br>Please try again or return to the home page.</p>

        <% if (exception != null && exception.getMessage() != null) { %>
            <div class="err-detail">
                <strong> Error Details:</strong>
                <span><%= exception.getMessage() %></span>
            </div>
        <% } %>

        <div class="btn-row">
            <button class="btn-back" onclick="history.back()">← Go Back</button>
            <a href="${pageContext.request.contextPath}/" class="btn-home">🏥 Return Home</a>
        </div>

        <div class="brand-footer">
            <a href="${pageContext.request.contextPath}/">🏥 Labnex Diagnostics</a> — Your Health, Our Priority
        </div>
    </div>

</body>
</html>
