<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<footer class="mt-auto py-5" style="background: rgba(255, 255, 255, 0.8); border-top: 1px solid rgba(0,0,0,0.05);">
    <div class="container">
        <div class="row gy-4">
            
            <!-- Column 1: Brand Info -->
            <div class="col-lg-4 col-md-6">
                <h5 class="fw-bold text-primary mb-3">Labnex Diagnostics</h5>
                <p class="text-muted small">
                    Providing world-class diagnostic services with state-of-the-art technology. 
                    Accurate results, timely reports, and compassionate care.
                </p>
                <div class="d-flex gap-3 mt-3">
                    <a href="#" class="text-secondary fs-5"><i class="bi bi-facebook"></i></a>
                    <a href="#" class="text-secondary fs-5"><i class="bi bi-twitter"></i></a>
                    <a href="#" class="text-secondary fs-5"><i class="bi bi-instagram"></i></a>
                    <a href="#" class="text-secondary fs-5"><i class="bi bi-linkedin"></i></a>
                </div>
            </div>

            <!-- Column 2: Quick Links -->
            <div class="col-lg-2 col-md-6 offset-lg-1">
                <h6 class="fw-bold mb-3">Quick Links</h6>
                <ul class="list-unstyled small d-flex flex-column gap-2">
                    <li><a href="${pageContext.request.contextPath}/" class="text-decoration-none text-muted hover-link">Home</a></li>
                    <li><a href="${pageContext.request.contextPath}/patient/packages" class="text-decoration-none text-muted hover-link">Packages</a></li>
                    <li><a href="${pageContext.request.contextPath}/about" class="text-decoration-none text-muted hover-link">About Us</a></li>
                    <li><a href="${pageContext.request.contextPath}/contact" class="text-decoration-none text-muted hover-link">Contact</a></li>
                </ul>
            </div>

            <!-- Column 3: Services -->
            <div class="col-lg-2 col-md-6">
                <h6 class="fw-bold mb-3">Services</h6>
                <ul class="list-unstyled small d-flex flex-column gap-2">
                    <li><span class="text-muted">Pathology</span></li>
                    <li><span class="text-muted">Radiology</span></li>
                    <li><span class="text-muted">Cardiology</span></li>
                    <li><span class="text-muted">Health Checkups</span></li>
                </ul>
            </div>

            <!-- Column 4: Contact -->
            <div class="col-lg-3 col-md-6">
                <h6 class="fw-bold mb-3">Contact Us</h6>
                <ul class="list-unstyled small d-flex flex-column gap-2 text-muted">
                    <li><i class="bi bi-geo-alt me-2 text-primary"></i> 123 Health Street, Med City, India</li>
                    <li><i class="bi bi-telephone me-2 text-primary"></i> +91 98765 43210</li>
                    <li><i class="bi bi-envelope me-2 text-primary"></i> support@labnex.com</li>
                    <li><i class="bi bi-clock me-2 text-primary"></i> 24/7 Open</li>
                </ul>
            </div>
        </div>

        <hr class="my-4 text-muted opacity-25">

        <div class="row align-items-center">
            <div class="col-md-6 text-center text-md-start small text-muted">
                &copy; 2026 Labnex Diagnostics Centre. All rights reserved.
            </div>
            <div class="col-md-6 text-center text-md-end small text-muted">
                <a href="#" class="text-muted text-decoration-none me-3">Privacy Policy</a>
                <a href="#" class="text-muted text-decoration-none">Terms of Service</a>
            </div>
        </div>
    </div>
</footer>

<!-- Essential JS Scripts for Layout (Bootstrap 5) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>