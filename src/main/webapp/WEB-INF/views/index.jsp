<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Labnex Diagnostics – Your Health, Our Priority</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Book diagnostic tests online at Labnex Diagnostics. NABL accredited lab with secure payments and instant digital reports.">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', 'Segoe UI', sans-serif; background: #f8faff; color: #222; }

        /* ── HERO ── */
        .hero {
            background: linear-gradient(135deg, #4a148c 0%, #6a1b9a 45%, #7b1fa2 100%);
            color: white;
            min-height: 88vh;
            display: flex;
            align-items: center;
            padding: 80px 40px;
            position: relative;
            overflow: hidden;
        }
        .hero::before {
            content: '';
            position: absolute;
            top: -120px; right: -120px;
            width: 600px; height: 600px;
            background: rgba(255,255,255,0.05);
            border-radius: 50%;
        }
        .hero::after {
            content: '';
            position: absolute;
            bottom: -140px; left: 10%;
            width: 500px; height: 500px;
            background: rgba(255,255,255,0.03);
            border-radius: 50%;
        }
        .hero-inner {
            max-width: 1140px;
            margin: 0 auto;
            display: flex;
            align-items: center;
            gap: 70px;
            width: 100%;
            position: relative;
            z-index: 1;
        }
        .hero-text { flex: 1; }
        .hero-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: rgba(236, 72, 153, 0.18);
            border: 1px solid rgba(236, 72, 153, 0.4);
            color: #f48fb1;
            padding: 7px 18px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 22px;
            animation: fadeDown 0.6s ease both;
        }
        .hero-text h1 {
            font-size: 54px;
            font-weight: 900;
            line-height: 1.12;
            margin-bottom: 20px;
            animation: fadeUp 0.7s ease 0.1s both;
            background: linear-gradient(135deg, #ffffff 0%, #e1bee7 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        .hero-text h1 span { color: #ce93d8; }
        .hero-text p {
            font-size: 18px;
            color: #e1bee7;
            line-height: 1.75;
            max-width: 520px;
            margin-bottom: 38px;
            animation: fadeUp 0.7s ease 0.2s both;
        }
        .hero-btns {
            display: flex;
            gap: 16px;
            flex-wrap: wrap;
            animation: fadeUp 0.7s ease 0.3s both;
        }
        .btn-green {
            padding: 15px 36px;
            background: linear-gradient(135deg, #9c27b0, #7b1fa2);
            color: white;
            text-decoration: none;
            border-radius: 30px;
            font-size: 16px;
            font-weight: 700;
            transition: all 0.2s;
            box-shadow: 0 4px 16px rgba(156, 39, 176, 0.4);
        }
        .btn-green:hover { transform: translateY(-2px); box-shadow: 0 6px 22px rgba(156, 39, 176, 0.5); color: white; }
        .btn-outline {
            padding: 15px 36px;
            background: rgba(255,255,255,0.1);
            color: white;
            text-decoration: none;
            border-radius: 30px;
            font-size: 16px;
            font-weight: 600;
            border: 2px solid rgba(255,255,255,0.3);
            transition: all 0.2s;
        }
        .btn-outline:hover { background: rgba(255,255,255,0.2); transform: translateY(-2px); color: white; }

        /* Hero Illustration */
        .hero-illus { flex: 0 0 400px; animation: fadeLeft 0.8s ease 0.2s both; }
        .hero-illus svg { width: 100%; filter: drop-shadow(0 20px 40px rgba(0,0,0,0.3)); }

        /* ── STATS ── */
        .stats-bar {
            background: white;
            padding: 32px 40px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.08);
        }
        .stats-inner {
            max-width: 1140px;
            margin: 0 auto;
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap;
            gap: 20px;
        }
        .stat-item { text-align: center; }
        .stat-item .n {
            font-size: 38px;
            font-weight: 800;
            color: #6a1b9a;
            font-variant-numeric: tabular-nums;
        }
        .stat-item .l { font-size: 13px; color: #888; margin-top: 4px; font-weight: 500; }

        /* ── SECTIONS ── */
        .section { padding: 80px 40px; }
        .sec-inner { max-width: 1140px; margin: 0 auto; }
        .sec-title { text-align: center; margin-bottom: 52px; }
        .sec-title h2 { font-size: 36px; font-weight: 800; color: #4a148c; margin-bottom: 14px; }
        .sec-title p { color: #888; font-size: 16px; max-width: 540px; margin: 0 auto; line-height: 1.7; }

        /* ── SERVICES ── */
        .services-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
            gap: 24px;
        }
        .svc-card {
            background: white;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(0,0,0,0.07);
            transition: transform 0.25s, box-shadow 0.25s;
            border: 1px solid rgba(0,0,0,0.04);
        }
        .svc-card:hover { transform: translateY(-6px); box-shadow: 0 12px 32px rgba(26,35,126,0.13); }
        .svc-img {
            height: 140px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 52px;
        }
        .svc-body { padding: 20px 22px; }
        .svc-body h3 { color: #6a1b9a; font-size: 16px; font-weight: 700; margin-bottom: 8px; }
        .svc-body p { color: #777; font-size: 13px; line-height: 1.65; }

        /* ── WHY CHOOSE US ── */
        .why-section { background: linear-gradient(135deg, #4a148c, #6a1b9a); color: white; }
        .why-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(240px, 1fr)); gap: 24px; }
        .why-card {
            background: rgba(255,255,255,0.08);
            border: 1px solid rgba(255,255,255,0.12);
            border-radius: 18px;
            padding: 28px;
            transition: background 0.2s;
        }
        .why-card:hover { background: rgba(255,255,255,0.13); }
        .why-card .wi { font-size: 36px; margin-bottom: 14px; }
        .why-card h3 { font-size: 16px; font-weight: 700; margin-bottom: 10px; }
        .why-card p { color: #90caf9; font-size: 13px; line-height: 1.75; }

        /* ── TEAM ── */
        .team-bg { background: #f3e5f5; }
        .team-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(220px, 1fr)); gap: 26px; }
        .team-card {
            background: white;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 4px 18px rgba(0,0,0,0.07);
            text-align: center;
            transition: transform 0.2s;
        }
        .team-card:hover { transform: translateY(-4px); }
        .team-avatar {
            height: 170px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 60px;
            font-weight: 800;
            color: white;
        }
        .team-body { padding: 20px 18px; }
        .team-body h3 { color: #6a1b9a; font-size: 16px; font-weight: 700; margin-bottom: 5px; }
        .team-body .role { color: #888; font-size: 13px; }
        .team-body .exp {
            display: inline-block;
            background: #e1bee7;
            color: #6a1b9a;
            font-size: 11px;
            font-weight: 700;
            padding: 3px 10px;
            border-radius: 10px;
            margin-top: 8px;
        }

        /* ── FOOTER ── */
        footer {
            background: linear-gradient(135deg, #4a148c, #6a1b9a);
            color: #e1bee7;
            padding: 40px;
            text-align: center;
        }
        footer p { font-size: 14px; line-height: 2.2; }
        footer a { color: #ce93d8; text-decoration: none; }
        footer a:hover { text-decoration: underline; }
        footer .copy { color: #ba68c8; font-size: 12px; margin-top: 14px; }
        .divider { width: 60px; height: 3px; background: #7b1fa2; border-radius: 2px; margin: 16px auto; }

        /* ── ANIMATIONS ── */
        @keyframes fadeUp   { from { opacity:0; transform: translateY(20px); } to { opacity:1; transform: none; } }
        @keyframes fadeDown { from { opacity:0; transform: translateY(-12px); } to { opacity:1; transform: none; } }
        @keyframes fadeLeft { from { opacity:0; transform: translateX(30px); } to { opacity:1; transform: none; } }

        @media(max-width: 860px) {
            .hero-inner { flex-direction: column; text-align: center; gap: 40px; }
            .hero-illus { display: none; }
            .hero-text h1 { font-size: 36px; }
            .hero-btns { justify-content: center; }
        }
    </style>
</head>
<body>

    <%@ include file="header.jsp" %>

    <!-- HERO -->
    <section class="hero">
        <div class="hero-inner">
            <div class="hero-text">
             
                <h1>Advanced Diagnostic<br>Pathology Services</h1>
                <p>Online pathology test booking with secure payments, accurate laboratory results, and 24/7 digital report access from the comfort of your home.</p>
                <div class="hero-btns">
                    <a href="${pageContext.request.contextPath}/register" class="btn-green">Book Tests Now →</a>
                    <a href="${pageContext.request.contextPath}/login"    class="btn-outline">Patient Login</a>
                </div>
            </div>
            <div class="hero-illus">
                <!-- Pathologist Professional Illustration -->
                <img src="${pageContext.request.contextPath}/images/hero/hero-pathologist.png" 
                     alt="Pathologist Laboratory" 
                     style="width: 100%; max-width: 500px; object-fit: contain;">
            </div>
        </div>
    </section>

    <!-- STATS -->
    <div class="stats-bar">
        <div class="stats-inner">
            <div class="stat-item">
                <div class="n" data-target="5000">5,000+</div>
                <div class="l">Patients Served</div>
            </div>
            <div class="stat-item">
                <div class="n">50+</div>
                <div class="l">Diagnostic Tests</div>
            </div>
            <div class="stat-item">
                <div class="n">15+</div>
                <div class="l">Years Experience</div>
            </div>
            <div class="stat-item">
                <div class="n">24/7</div>
                <div class="l">Report Access</div>
            </div>
        </div>
    </div>

    <!-- SERVICES -->
    <section class="section">
        <div class="sec-inner">
            <div class="sec-title">
                <h2>Our Diagnostic Services</h2>
                <p>State-of-the-art diagnostic facilities delivering accurate, timely results you can trust</p>
            </div>
            <div class="services-grid">
                <div class="svc-card">
                    <div class="svc-img" style="background: linear-gradient(135deg,#e1bee7,#ce93d8); display: flex; align-items: center; justify-content: center;">
                        <div style="font-size: 52px;">🩸</div>
                    </div>
                    <div class="svc-body"><h3>Blood Tests</h3><p>CBC, Lipid Profile, Thyroid, Diabetes screening with same-day results.</p></div>
                </div>
                <div class="svc-card">
                    <div class="svc-img" style="background: linear-gradient(135deg,#f3e5f5,#e1bee7); display: flex; align-items: center; justify-content: center;">
                        <img src="${pageContext.request.contextPath}/images/services/icon-pathology-tests.png" alt="Pathology Tests" style="width: 60px; height: 60px;">
                    </div>
                    <div class="svc-body"><h3>Pathology Tests</h3><p>Comprehensive pathology testing with expert laboratory analysis.</p></div>
                </div>
                <div class="svc-card">
                    <div class="svc-img" style="background: linear-gradient(135deg,#ce93d8,#ba68c8); display: flex; align-items: center; justify-content: center;">
                        <img src="${pageContext.request.contextPath}/images/services/icon-microscopy.png" alt="Microscopy" style="width: 60px; height: 60px;">
                    </div>
                    <div class="svc-body"><h3>Microscopy</h3><p>Advanced microscopic analysis for histopathology and cytology samples.</p></div>
                </div>
                <div class="svc-card">
                    <div class="svc-img" style="background: linear-gradient(135deg,#ba68c8,#ab47bc); display: flex; align-items: center; justify-content: center;">
                        <img src="${pageContext.request.contextPath}/images/services/icon-biochemistry.png" alt="Biochemistry" style="width: 60px; height: 60px;">
                    </div>
                    <div class="svc-body"><h3>Biochemistry</h3><p>Complete biochemical analysis with automated analyzer technology.</p></div>
                </div>
                <div class="svc-card">
                    <div class="svc-img" style="background: linear-gradient(135deg,#ab47bc,#9c27b0); display: flex; align-items: center; justify-content: center;">
                        <img src="${pageContext.request.contextPath}/images/services/icon-immunology.png" alt="Immunology" style="width: 60px; height: 60px;">
                    </div>
                    <div class="svc-body"><h3>Immunology</h3><p>Immunological testing including hormones and serology panels.</p></div>
                </div>
                <div class="svc-card">
                    <div class="svc-img" style="background: linear-gradient(135deg,#9c27b0,#9c27b0); display: flex; align-items: center; justify-content: center;">
                        <img src="${pageContext.request.contextPath}/images/services/icon-digital-reports.png" alt="Digital Reports" style="width: 60px; height: 60px;">
                    </div>
                    <div class="svc-body"><h3>Digital Reports</h3><p>24/7 access to detailed pathology reports via appointment ID.</p></div>
                </div>
            </div>
        </div>
    </section>

    <!-- WHY CHOOSE US -->
    <section class="section why-section">
        <div class="sec-inner">
            <div class="sec-title">
                <h2 style="color:white;">Why Choose Labnex?</h2>
                <p style="color:#90caf9;">Trusted diagnostics, modern technology, compassionate care</p>
            </div>
            <div class="why-grid">
                <div class="why-card">
                    <div class="wi">ID</div>
                    <h3>Unique Appointment ID</h3>
                    <p>Every booking generates a unique ID. Use it anytime to access your reports — no login required.</p>
                </div>
                <div class="why-card">
                    <div class="wi">Card💳</div>
                    <h3>Secure Online Payment</h3>
                    <p>Pay securely via Razorpay before your appointment. Multiple payment options supported.</p>
                </div>
                <div class="why-card">
                    <div class="wi">📧</div>
                    <h3>Instant Email Updates</h3>
                    <p>Booking confirmations, status changes and report notifications sent directly to your inbox.</p>
                </div>
                <div class="why-card">
                    <div class="wi">🔒</div>
                    <h3>Private &amp; Secure</h3>
                    <p>Your health data is encrypted and accessible only to you via your appointment ID.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- TEAM -->
    <section class="section team-bg">
        <div class="sec-inner">
            <div class="sec-title">
                <h2>Our Medical Team</h2>
                <p>Experienced specialists committed to accurate diagnostics and patient care</p>
            </div>
            <div class="team-grid">
                <div class="team-card">
                 <div class="team-avatar" style="background: linear-gradient(135deg,#7b1fa2,#6a1b9a); overflow: hidden;">
    <img src="${pageContext.request.contextPath}/images/team/doctor-rajesh.jpg" 
         alt="Dr. Rajesh Sharma" 
         style="width: 100%; height: 100%; object-fit: cover;"
         onerror="this.style.display='none'">
</div>
                    <div class="team-body">
                        <h3>Dr. Rajesh Sharma</h3>
                        <p class="role">Chief Pathologist</p>
                        <span class="exp">20 Years Experience</span>
                    </div>
                </div>
                <div class="team-card">
                <div class="team-avatar" style="background: linear-gradient(135deg,#7b1fa2,#6a1b9a); overflow: hidden;">
    <img src="${pageContext.request.contextPath}/images/team/doctor-priya.png" 
         alt="Dr. Priya Mehta" 
         style="width: 100%; height: 100%; object-fit: cover;"
         onerror="this.style.display='none'">
</div>
                    <div class="team-body">
                        <h3>Dr. Priya Mehta</h3>
                        <p class="role">Pathologist </p>
                        <span class="exp">15 Years Experience</span>
                    </div>
                </div>
                <div class="team-card">
<div class="team-avatar" style="background: linear-gradient(135deg,#7b1fa2,#6a1b9a); overflow: hidden;">
    <img src="${pageContext.request.contextPath}/images/team/doctor-amit.png" 
         alt="Dr. Amit Patel" 
         style="width: 100%; height: 100%; object-fit: cover;"
         onerror="this.style.display='none'">
</div>                    <div class="team-body">
                        <h3>Dr. Amit Patel</h3>
                        <p class="role">Hematology Specialist</p>
                        <span class="exp">18 Years Experience</span>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- FOOTER -->
    <footer>
        <p> <strong style="color:white;">Labnex Pathology Lab</strong></p>
        <div class="divider"></div>
        <p><Location->location</Location-> 123 Medical Park, Pathology Center, India — 400001</p>
        <p> Phone- +91 98765 43210 &nbsp;|&nbsp;  <a href="mail to:labnexdiagnostic@gmail.com">labnexdiagnostic@gmail.com</a></p>
        <p class="copy">© 2026 Labnex Pathology Lab. All rights reserved.</p>
    </footer>

</body>
</html>







