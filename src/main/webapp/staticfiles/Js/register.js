document.addEventListener('DOMContentLoaded', function() {
    const togglePassword = document.getElementById('togglePassword');
    const passwordInput = document.getElementById('password');
    const registerForm = document.getElementById('registerForm');
    const emailInput = document.getElementById('email');
    const fullnameInput = document.getElementById('fullname');
    const phonenumberInput = document.getElementById('phonenumber');
    
    let hasUserInteracted = false;

    // Password toggle functionality
    if (togglePassword && passwordInput) {
        const eyeOpen = togglePassword.querySelector('.eye-open');
        const eyeClosed = togglePassword.querySelector('.eye-closed');

        togglePassword.addEventListener('click', function() {
            const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
            passwordInput.setAttribute('type', type);
            
            // Toggle icons
            if (type === 'text') {
                eyeOpen.style.display = 'block';
                eyeClosed.style.display = 'none';
            } else {
                eyeOpen.style.display = 'none';
                eyeClosed.style.display = 'block';
            }
        });
    }

    // Track user interaction
    function markUserInteraction() {
        if (!hasUserInteracted) {
            hasUserInteracted = true;
        }
    }

    // Real-time validation on blur (when user leaves the field)
    function setupFieldValidation(field, validationFunction) {
        if (!field) return;
        
        field.addEventListener('blur', function() {
            if (hasUserInteracted || field.value.trim() !== '') {
                validationFunction();
            }
        });
        
        field.addEventListener('input', function() {
            markUserInteraction();
            // Clear error when user starts typing
            if (field.classList.contains('error')) {
                const fieldName = field.id;
                const errorElement = document.getElementById(fieldName + 'Error');
                clearError(field, errorElement);
            }
        });
    }

    // Setup validation for all fields
    setupFieldValidation(emailInput, validateEmail);
    setupFieldValidation(fullnameInput, validateFullName);
    setupFieldValidation(phonenumberInput, validatePhoneNumber);
    setupFieldValidation(passwordInput, validatePassword);

    // Form submission validation
    if (registerForm) {
        registerForm.addEventListener('submit', function(event) {
            // Mark that user has interacted when they try to submit
            hasUserInteracted = true;
            
            // Validate all fields on submit
            const isEmailValid = validateEmail();
            const isFullNameValid = validateFullName();
            const isPhoneValid = validatePhoneNumber();
            const isPasswordValid = validatePassword();
            
            const isFormValid = isEmailValid && isFullNameValid && isPhoneValid && isPasswordValid;
            
            if (!isFormValid) {
                event.preventDefault();
                // Show all errors
                showAllErrors();
                // Focus on first invalid field
                focusFirstInvalidField();
            }
            // If form is valid, it will submit normally
        });
    }

    function validateEmail() {
        const email = emailInput.value.trim();
        const emailError = document.getElementById('emailError');
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        
        if (email === '') {
            showError(emailInput, emailError, 'Email is required');
            return false;
        }
        
        if (!emailRegex.test(email)) {
            showError(emailInput, emailError, 'Please enter a valid email address');
            return false;
        }
        
        clearError(emailInput, emailError);
        return true;
    }

    function validateFullName() {
        const fullname = fullnameInput.value.trim();
        const fullnameError = document.getElementById('fullnameError');
        const nameRegex = /^[a-zA-Z\s]{2,50}$/;
        
        if (fullname === '') {
            showError(fullnameInput, fullnameError, 'Full name is required');
            return false;
        }
        
        if (!nameRegex.test(fullname)) {
            showError(fullnameInput, fullnameError, 'Full name must be 2-50 characters and contain only letters and spaces');
            return false;
        }
        
        clearError(fullnameInput, fullnameError);
        return true;
    }

    function validatePhoneNumber() {
        const phone = phonenumberInput.value.trim();
        const phoneError = document.getElementById('phoneError');
        const phoneRegex = /^\d{10}$/;
        
        if (phone === '') {
            showError(phonenumberInput, phoneError, 'Phone number is required');
            return false;
        }
        
        if (!phoneRegex.test(phone)) {
            showError(phonenumberInput, phoneError, 'Please enter a valid 10-digit phone number');
            return false;
        }
        
        clearError(phonenumberInput, phoneError);
        return true;
    }

    function validatePassword() {
        const password = passwordInput.value.trim();
        const passwordError = document.getElementById('passwordError');
        
        if (password === '') {
            showError(passwordInput, passwordError, 'Password is required');
            return false;
        }
        
        if (password.length < 8) {
            showError(passwordInput, passwordError, 'Password must be at least 8 characters long');
            return false;
        }
        
        // Check for at least one uppercase, one lowercase, one number, and one special character
        const hasUpperCase = /[A-Z]/.test(password);
        const hasLowerCase = /[a-z]/.test(password);
        const hasNumbers = /\d/.test(password);
        const hasSpecialChar = /[@$!%*?&]/.test(password);
        
        if (!hasUpperCase || !hasLowerCase || !hasNumbers || !hasSpecialChar) {
            showError(passwordInput, passwordError, 'Password must include at least one uppercase letter, one lowercase letter, one number, and one special character (@$!%*?&)');
            return false;
        }
        
        clearError(passwordInput, passwordError);
        return true;
    }

    function showError(input, errorElement, message) {
        input.classList.add('error');
        input.classList.remove('valid');
        errorElement.textContent = message;
        errorElement.classList.add('show');
    }

    function clearError(input, errorElement) {
        input.classList.remove('error');
        // Only add valid class if field has content and user has interacted
        if (input.value.trim() !== '' && hasUserInteracted) {
            input.classList.add('valid');
        }
        errorElement.classList.remove('show');
        errorElement.textContent = '';
    }

    function showAllErrors() {
        // Force validation of all fields to show errors
        validateEmail();
        validateFullName();
        validatePhoneNumber();
        validatePassword();
    }

    function focusFirstInvalidField() {
        const fields = [emailInput, fullnameInput, phonenumberInput, passwordInput];
        
        for (let field of fields) {
            if (field.classList.contains('error')) {
                field.focus();
                break;
            }
        }
    }

    // Initialize - no validation on page load
    // Errors will only show after user interaction or form submission
});