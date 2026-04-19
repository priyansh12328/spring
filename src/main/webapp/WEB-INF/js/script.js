/**
 * 
 */
document.addEventListener('DOMContentLoaded', function() {
    
    // --- 1. BOOTSTRAP TOAST & ALERTS ---
    const tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
    tooltipTriggerList.map(function (tooltipTriggerEl) {
        return new bootstrap.Tooltip(tooltipTriggerEl);
    });

    // --- 2. OTP INPUT HANDLING (verifyMobile.jsp) ---
    const otpInputs = document.querySelectorAll('.otp-field');
    if (otpInputs.length > 0) {
        otpInputs.forEach((input, index) => {
            input.addEventListener('keyup', (e) => {
                if (e.key >= 0 && e.key <= 9) {
                    // Move to next input
                    if (index < otpInputs.length - 1) {
                        otpInputs[index + 1].focus();
                    }
                } else if (e.key === 'Backspace') {
                    // Move to previous input
                    if (index > 0) {
                        otpInputs[index - 1].focus();
                    }
                }
            });
            
            // Allow pasting full OTP
            input.addEventListener('paste', (e) => {
                e.preventDefault();
                const text = e.clipboardData.getData('text');
                if (text.length === otpInputs.length && /^\d+$/.test(text)) {
                    otpInputs.forEach((field, i) => field.value = text[i]);
                    // Auto submit if last field filled
                    document.getElementById('otpForm').submit();
                }
            });
        });
    }

    // --- 3. PASSWORD CONFIRMATION MATCH (resetPassword.jsp) ---
    const resetForm = document.getElementById('resetPasswordForm');
    if(resetForm) {
        resetForm.addEventListener('submit', function(e) {
            const pass = document.getElementById('newPassword').value;
            const confirm = document.getElementById('confirmPassword').value;
            if(pass !== confirm) {
                e.preventDefault();
                document.getElementById('passwordError').textContent = "Passwords do not match!";
                document.getElementById('passwordError').style.display = "block";
            }
        });
    }

    // --- 4. PROFILE FORM EDIT TOGGLE (patientProfile.jsp) ---
    window.toggleEdit = function() {
        const inputs = document.querySelectorAll('.profile-input');
        const btn = document.getElementById('editBtn');
        const saveBtn = document.getElementById('saveBtn');

        inputs.forEach(input => input.disabled = !input.disabled);
        
        if (saveBtn.style.display === 'none') {
            saveBtn.style.display = 'inline-block';
            btn.textContent = 'Cancel';
            btn.classList.replace('btn-secondary', 'btn-outline-danger');
        } else {
            saveBtn.style.display = 'none';
            btn.textContent = 'Edit Profile';
            btn.classList.replace('btn-outline-danger', 'btn-secondary');
            // Reload to reset changes
            window.location.reload(); 
        }
    };
    
    // --- 5. CLIENT SIDE VALIDATION UTILS ---
    const forms = document.querySelectorAll('.needs-validation');
    Array.prototype.slice.call(forms).forEach(function (form) {
        form.addEventListener('submit', function (event) {
            if (!form.checkValidity()) {
                event.preventDefault();
                event.stopPropagation();
            }
            form.classList.add('was-validated');
        }, false);
    });
});