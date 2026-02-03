<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Profile Page</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #667eea, #764ba2);
        display: flex;
        align-items: center;
        justify-content: center;
        min-height: 100vh;
        margin: 0;
        padding: 20px;
        position: relative;
        overflow: hidden;
    }

    body::before {
        content: '';
        position: absolute;
        top: -50%;
        left: -50%;
        width: 200%;
        height: 200%;
        background: radial-gradient(circle, rgba(255,255,255,0.1) 1px, transparent 1px);
        background-size: 50px 50px;
        animation: float 20s infinite linear;
        pointer-events: none;
    }

    @keyframes float {
        0% { transform: translate(0, 0) rotate(0deg); }
        100% { transform: translate(-50px, -50px) rotate(360deg); }
    }

    .box {
        background: rgba(255, 255, 255, 0.95);
        border-radius: 24px;
        box-shadow: 
            0 20px 40px rgba(0, 0, 0, 0.1),
            0 0 0 1px rgba(255, 255, 255, 0.2);
        text-align: center;
        padding: 50px 40px;
        width: 100%;
        max-width: 420px;
        animation: fadeInUp 0.8s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        backdrop-filter: blur(10px);
        position: relative;
        z-index: 1;
        border: 1px solid rgba(255, 255, 255, 0.3);
    }

    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(40px) scale(0.95);
        }
        to {
            opacity: 1;
            transform: translateY(0) scale(1);
        }
    }

    .box::before {
        content: '';
        position: absolute;
        top: -2px;
        left: -2px;
        right: -2px;
        bottom: -2px;
        background: linear-gradient(45deg, #ff6b6b, #4ecdc4, #45b7d1, #96ceb4, #ffeaa7, #dda0dd, #ff6b6b);
        background-size: 400%;
        border-radius: 26px;
        z-index: -1;
        animation: glowing 20s linear infinite;
        opacity: 0.3;
        filter: blur(5px);
    }

    @keyframes glowing {
        0% { background-position: 0 0; }
        50% { background-position: 400% 0; }
        100% { background-position: 0 0; }
    }

    h1 {
        font-size: 2.5rem;
        background: linear-gradient(135deg, #2E3A87, #5563DE);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        margin-bottom: 20px;
        text-transform: uppercase;
        letter-spacing: 2px;
        font-weight: 700;
        position: relative;
    }

    h1::after {
        content: '';
        position: absolute;
        bottom: -10px;
        left: 50%;
        transform: translateX(-50%);
        width: 60px;
        height: 3px;
        background: linear-gradient(90deg, #5563DE, #6E8BFE);
        border-radius: 2px;
    }

    p.tagline {
        font-size: 1.1rem;
        color: #666;
        margin-bottom: 40px;
        line-height: 1.6;
        font-style: italic;
        position: relative;
        padding: 0 20px;
    }

    .form-group {
        margin-bottom: 20px;
        position: relative;
    }

    button {
        background: linear-gradient(135deg, #5563DE, #6E8BFE);
        color: #fff;
        border: none;
        border-radius: 50px;
        padding: 16px 40px;
        font-size: 1.1rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        box-shadow: 
            0 8px 20px rgba(85, 99, 222, 0.3),
            inset 0 1px 0 rgba(255, 255, 255, 0.3);
        position: relative;
        overflow: hidden;
        width: 100%;
        letter-spacing: 0.5px;
        text-transform: uppercase;
    }

    button::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
        transition: left 0.5s;
    }

    button:hover::before {
        left: 100%;
    }

    button:hover {
        background: linear-gradient(135deg, #3E4FC1, #5C7BFF);
        transform: translateY(-3px) scale(1.02);
        box-shadow: 
            0 12px 25px rgba(85, 99, 222, 0.4),
            inset 0 1px 0 rgba(255, 255, 255, 0.3);
    }

    button:active {
        transform: translateY(-1px) scale(1);
        box-shadow: 
            0 6px 15px rgba(85, 99, 222, 0.3),
            inset 0 1px 0 rgba(255, 255, 255, 0.3);
    }

    .btn-logout {
        background: linear-gradient(135deg, #5563DE, #6E8BFE);
    }

    .btn-delete {
        background: linear-gradient(135deg, #ff6b6b, #ee5a52);
        box-shadow: 
            0 8px 20px rgba(255, 107, 107, 0.3),
            inset 0 1px 0 rgba(255, 255, 255, 0.3);
    }

    .btn-delete:hover {
        background: linear-gradient(135deg, #ff5252, #e74c3c);
        box-shadow: 
            0 12px 25px rgba(255, 107, 107, 0.4),
            inset 0 1px 0 rgba(255, 255, 255, 0.3);
    }

    .floating-icons {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        pointer-events: none;
        z-index: 0;
    }

    .floating-icon {
        position: absolute;
        font-size: 1.5rem;
        opacity: 0.1;
        animation: floatIcon 15s infinite linear;
    }

    @keyframes floatIcon {
        0% {
            transform: translate(0, 0) rotate(0deg);
        }
        25% {
            transform: translate(100px, -50px) rotate(90deg);
        }
        50% {
            transform: translate(50px, 100px) rotate(180deg);
        }
        75% {
            transform: translate(-50px, 50px) rotate(270deg);
        }
        100% {
            transform: translate(0, 0) rotate(360deg);
        }
    }

    .pulse {
        animation: pulse 2s infinite;
    }

    @keyframes pulse {
        0% { transform: scale(1); }
        50% { transform: scale(1.05); }
        100% { transform: scale(1); }
    }

    @media (max-width: 480px) {
        .box {
            padding: 40px 30px;
            margin: 20px;
        }
        
        h1 {
            font-size: 2rem;
        }
        
        button {
            padding: 14px 30px;
            font-size: 1rem;
        }
    }
</style>

<script>
function confirmLogout() {
    return showCustomConfirm(
        'Logout Confirmation',
        'Are you sure you want to logout?',
        '#5563DE',
        'fas fa-sign-out-alt'
    );
}

function confirmtodelete() {
    return showCustomConfirm(
        'Delete Account',
        'Are you sure you want to delete your account? This action cannot be undone.',
        '#ff6b6b',
        'fas fa-exclamation-triangle'
    );
}

function showCustomConfirm(title, message, color, icon) {
    return new Promise((resolve) => {
        const overlay = document.createElement('div');
        overlay.style.cssText = `
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.7);
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 1000;
            backdrop-filter: blur(5px);
            animation: fadeIn 0.3s ease;
        `;

        const dialog = document.createElement('div');
        dialog.style.cssText = `
            background: white;
            padding: 40px;
            border-radius: 20px;
            text-align: center;
            max-width: 400px;
            width: 90%;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            animation: scaleIn 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            border: 1px solid rgba(255, 255, 255, 0.2);
        `;

        dialog.innerHTML = `
            <div style="font-size: 3rem; margin-bottom: 20px; color: ${color}">
                <i class="${icon}"></i>
            </div>
            <h2 style="margin-bottom: 15px; color: #2d3748; font-size: 1.5rem;">${title}</h2>
            <p style="margin-bottom: 30px; color: #718096; line-height: 1.6;">${message}</p>
            <div style="display: flex; gap: 12px; justify-content: center;">
                <button onclick="this.closest('.confirm-overlay').remove(); resolve(false)" 
                    style="padding: 12px 30px; border: 2px solid #e2e8f0; background: transparent; color: #718096; border-radius: 25px; cursor: pointer; font-weight: 600; transition: all 0.3s ease;">
                    Cancel
                </button>
                <button onclick="this.closest('.confirm-overlay').remove(); resolve(true)" 
                    style="padding: 12px 30px; border: none; border-radius: 25px; cursor: pointer; font-weight: 600; color: white; background: ${color}; transition: all 0.3s ease; box-shadow: 0 4px 15px ${color}40;">
                    Confirm
                </button>
            </div>
        `;

        overlay.appendChild(dialog);
        overlay.className = 'confirm-overlay';
        document.body.appendChild(overlay);

        // Add styles for animation
        const style = document.createElement('style');
        style.textContent = `
            @keyframes fadeIn {
                from { opacity: 0; }
                to { opacity: 1; }
            }
            @keyframes scaleIn {
                from { transform: scale(0.8); opacity: 0; }
                to { transform: scale(1); opacity: 1; }
            }
            .confirm-overlay button:hover {
                transform: translateY(-2px);
            }
        `;
        document.head.appendChild(style);

        // Cleanup
        overlay.addEventListener('click', (e) => {
            if (e.target === overlay) {
                overlay.remove();
                style.remove();
                resolve(false);
            }
        });
    });
}

// Enhanced form submission handlers
document.addEventListener('DOMContentLoaded', function() {
    // Add floating icons
    createFloatingIcons();
    
    // Enhanced form submissions
    const forms = document.querySelectorAll('form');
    forms.forEach(form => {
        form.addEventListener('submit', async function(e) {
            e.preventDefault();
            
            const button = this.querySelector('button');
            const originalText = button.innerHTML;
            
            // Add loading state
            button.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Processing...';
            button.disabled = true;
            
            try {
                if (this.action.includes('profilelogout')) {
                    const result = await confirmLogout();
                    if (result) {
                        // Add success animation before submit
                        button.style.background = 'linear-gradient(135deg, #4CAF50, #45a049)';
                        button.innerHTML = '<i class="fas fa-check"></i> Logging out...';
                        setTimeout(() => this.submit(), 1000);
                    } else {
                        resetButton(button, originalText);
                    }
                } else if (this.action.includes('profilelogin')) {
                    const result = await confirmtodelete();
                    if (result) {
                        button.style.background = 'linear-gradient(135deg, #ff6b6b, #ee5a52)';
                        button.innerHTML = '<i class="fas fa-trash"></i> Deleting...';
                        setTimeout(() => this.submit(), 1000);
                    } else {
                        resetButton(button, originalText);
                    }
                }
            } catch (error) {
                resetButton(button, originalText);
            }
        });
    });
    
    function resetButton(button, originalText) {
        button.innerHTML = originalText;
        button.disabled = false;
    }
    
    function createFloatingIcons() {
        const icons = ['☕', '❤️', '⭐', '✨', '🌟', '💫'];
        const container = document.createElement('div');
        container.className = 'floating-icons';
        
        for (let i = 0; i < 12; i++) {
            const icon = document.createElement('div');
            icon.className = 'floating-icon';
            icon.textContent = icons[Math.floor(Math.random() * icons.length)];
            icon.style.left = Math.random() * 100 + '%';
            icon.style.top = Math.random() * 100 + '%';
            icon.style.animationDelay = Math.random() * 5 + 's';
            icon.style.fontSize = (Math.random() * 1 + 1) + 'rem';
            container.appendChild(icon);
        }
        
        document.body.appendChild(container);
    }
    
    // Add ripple effect to buttons
    document.addEventListener('click', function(e) {
        if (e.target.tagName === 'BUTTON') {
            createRipple(e);
        }
    });
    
    function createRipple(event) {
        const button = event.currentTarget;
        const circle = document.createElement('span');
        const diameter = Math.max(button.clientWidth, button.clientHeight);
        const radius = diameter / 2;
        
        circle.style.width = circle.style.height = diameter + 'px';
        circle.style.left = (event.clientX - button.getBoundingClientRect().left - radius) + 'px';
        circle.style.top = (event.clientY - button.getBoundingClientRect().top - radius) + 'px';
        circle.classList.add('ripple');
        
        const ripple = button.getElementsByClassName('ripple')[0];
        if (ripple) {
            ripple.remove();
        }
        
        button.appendChild(circle);
    }
});

// Add ripple styles
const rippleStyle = document.createElement('style');
rippleStyle.textContent = `
    .ripple {
        position: absolute;
        border-radius: 50%;
        background: rgba(255, 255, 255, 0.6);
        transform: scale(0);
        animation: ripple-animation 0.6s linear;
        pointer-events: none;
    }
    
    @keyframes ripple-animation {
        to {
            transform: scale(4);
            opacity: 0;
        }
    }
    
    button {
        position: relative;
        overflow: hidden;
    }
`;
document.head.appendChild(rippleStyle);
</script>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

</head>
<body>

    <div class="box pulse">
        <h1>Profile Page</h1>
        <p class="tagline">
            Thank you for visiting our cafe.<br>
            We truly appreciate your time and trust — see you again soon!
        </p>

        <div class="form-group">
            <form action="profilelogout" method="post">
                <button type="submit" class="btn-logout">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </button>
            </form>
        </div>
        
        <div class="form-group">
            <form action="profilelogin" method="post">
                <button type="submit" class="btn-delete">
                    <i class="fas fa-trash-alt"></i> Delete Account
                </button>
            </form>
        </div>
        
    </div>

</body>
</html>