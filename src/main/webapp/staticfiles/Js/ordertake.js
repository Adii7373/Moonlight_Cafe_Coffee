// Order Form Enhancement
document.addEventListener('DOMContentLoaded', function() {
    const orderForm = document.querySelector('.order-form');
    const submitBtn = orderForm.querySelector('.submit-btn');
    const btnText = submitBtn.querySelector('.btn-text');
    const btnIcon = submitBtn.querySelector('.btn-icon');

    // Form validation
    orderForm.addEventListener('submit', function(e) {
        if (!validateForm()) {
            e.preventDefault();
        } else {
            // Optional: Add loading state for better UX
            submitBtn.classList.add('loading');
            btnText.textContent = 'Ordering...';
            btnIcon.style.opacity = '0';
        }
    });

    function validateForm() {
        const date = document.getElementById('date').value;
        const coffeeName = document.getElementById('ordername').value;
        const quantity = document.getElementById('quantity').value;

        // Remove existing error messages
        const existingErrors = document.querySelectorAll('.error-message');
        existingErrors.forEach(error => error.remove());

        let isValid = true;

        if (!date) {
            showError('Please select a delivery date');
            isValid = false;
        }

        if (!coffeeName.trim()) {
            showError('Please enter a coffee name');
            isValid = false;
        }

        if (!quantity.trim()) {
            showError('Please enter the quantity');
            isValid = false;
        } else if (isNaN(quantity) || parseInt(quantity) <= 0) {
            showError('Please enter a valid quantity (numbers only)');
            isValid = false;
        }

        return isValid;
    }

    function showError(message) {
        const errorDiv = document.createElement('div');
        errorDiv.className = 'error-message';
        errorDiv.style.cssText = `
            background: linear-gradient(135deg, #ff6b6b, #ee5a52);
            color: white;
            padding: 12px 16px;
            border-radius: 12px;
            margin-bottom: 20px;
            text-align: center;
            font-weight: 500;
            box-shadow: 0 4px 12px rgba(255, 107, 107, 0.3);
            animation: slideIn 0.3s ease-out;
        `;
        errorDiv.textContent = message;

        orderForm.insertBefore(errorDiv, orderForm.firstChild);

        // Auto remove after 5 seconds
        setTimeout(() => {
            if (errorDiv.parentNode) {
                errorDiv.style.animation = 'slideOut 0.3s ease-in';
                setTimeout(() => errorDiv.remove(), 300);
            }
        }, 5000);
    }

    // Add input focus effects
    const inputs = document.querySelectorAll('.form-input');
    inputs.forEach(input => {
        input.addEventListener('focus', function() {
            this.parentElement.classList.add('focused');
        });
        
        input.addEventListener('blur', function() {
            this.parentElement.classList.remove('focused');
        });
    });

    // Set minimum date to today
    const dateInput = document.getElementById('date');
    const today = new Date().toISOString().split('T')[0];
    dateInput.min = today;

    // Add CSS for animations
    const style = document.createElement('style');
    style.textContent = `
        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @keyframes slideOut {
            from {
                opacity: 1;
                transform: translateY(0);
            }
            to {
                opacity: 0;
                transform: translateY(-20px);
            }
        }
        
        .loading {
            position: relative;
            pointer-events: none;
        }
        
        .loading::after {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 20px;
            height: 20px;
            margin: -10px 0 0 -10px;
            border: 2px solid transparent;
            border-top: 2px solid currentColor;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }
        
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
    `;
    document.head.appendChild(style);

    // Initialize coffee beans
    createCoffeeBeans(10);
});

function createCoffeeBeans(count) {
    const background = document.querySelector('.coffee-background');
    
    for (let i = 0; i < count; i++) {
        const bean = document.createElement('div');
        bean.className = 'coffee-bean';
        bean.style.cssText = `
            top: ${Math.random() * 100}%;
            left: ${Math.random() * 100}%;
            animation-delay: ${Math.random() * -20}s;
            opacity: ${0.05 + Math.random() * 0.1};
        `;
        background.appendChild(bean);
    }
}