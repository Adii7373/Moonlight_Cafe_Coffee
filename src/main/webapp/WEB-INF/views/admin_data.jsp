<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Data | Moonlight Cafe</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        :root {
            --primary-color: #8a2be2;
            --secondary-color: #ff6b6b;
            --accent-color: #4ecdc4;
            --background-color: #0f0c29;
            --text-color: #ffffff;
            --card-bg: rgba(255, 255, 255, 0.08);
        }

        body {
            background: linear-gradient(-45deg, #0f0c29, #302b63, #24243e, #1a1a2e);
            background-size: 400% 400%;
            animation: gradientShift 15s ease infinite;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            color: var(--text-color);
            overflow: hidden;
        }

        @keyframes gradientShift {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .container {
            width: 100%;
            max-width: 450px;
        }

        .login-card {
            background: var(--card-bg);
            backdrop-filter: blur(15px);
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
            padding: 40px 35px;
            position: relative;
            overflow: hidden;
        }

        .login-card::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, rgba(255,255,255,0) 70%);
            z-index: -1;
        }

        .header {
            text-align: center;
            margin-bottom: 40px;
            position: relative;
        }

        .cafe-name {
            font-size: 2.8rem;
            font-weight: 800;
            margin-bottom: 10px;
            position: relative;
            display: inline-block;
            background: linear-gradient(45deg, var(--primary-color), var(--secondary-color), var(--accent-color));
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            text-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
            animation: textGlow 3s ease-in-out infinite alternate;
        }

        @keyframes textGlow {
            0% { filter: drop-shadow(0 0 5px rgba(138, 43, 226, 0.5)); }
            50% { filter: drop-shadow(0 0 15px rgba(255, 107, 107, 0.5)); }
            100% { filter: drop-shadow(0 0 10px rgba(78, 205, 196, 0.5)); }
        }

        .subtitle {
            font-size: 1.1rem;
            opacity: 0.8;
            letter-spacing: 1px;
        }

        .highlight {
            color: var(--accent-color);
            font-weight: 600;
            position: relative;
            display: inline-block;
        }

        .highlight::after {
            content: '';
            position: absolute;
            bottom: -2px;
            left: 0;
            width: 100%;
            height: 3px;
            background: var(--accent-color);
            border-radius: 2px;
            animation: highlightPulse 2s infinite;
        }

        @keyframes highlightPulse {
            0%, 100% { transform: scaleX(1); opacity: 1; }
            50% { transform: scaleX(0.8); opacity: 0.7; }
        }

        .form-group {
            margin-bottom: 25px;
            position: relative;
        }

        .input-container {
            position: relative;
        }

        .form-group input {
            width: 100%;
            padding: 16px 50px 16px 20px;
            background: rgba(255, 255, 255, 0.1);
            border: 2px solid rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            color: var(--text-color);
            font-size: 1rem;
            transition: all 0.3s ease;
            outline: none;
        }

        .form-group input::placeholder {
            color: rgba(255, 255, 255, 0.5);
        }

        .form-group input:focus {
            background: rgba(255, 255, 255, 0.15);
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(138, 43, 226, 0.3);
        }

        .input-icon {
            position: absolute;
            right: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: rgba(255, 255, 255, 0.6);
            transition: all 0.3s ease;
        }

        .form-group input:focus + .input-icon {
            color: var(--primary-color);
        }

        .btn-login {
            width: 100%;
            padding: 16px;
            background: linear-gradient(45deg, var(--primary-color), var(--secondary-color));
            border: none;
            border-radius: 12px;
            color: white;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.4s ease;
            box-shadow: 0 10px 20px rgba(138, 43, 226, 0.3);
            position: relative;
            overflow: hidden;
        }

        .btn-login::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: 0.5s;
        }

        .btn-login:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 25px rgba(138, 43, 226, 0.5);
        }

        .btn-login:hover::before {
            left: 100%;
        }

        .btn-login:active {
            transform: translateY(0);
        }

        .particles {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -1;
        }

        .particle {
            position: absolute;
            background: var(--primary-color);
            border-radius: 50%;
            opacity: 0.5;
            animation: float 15s infinite linear;
        }

        .color-change {
            animation: colorChange 10s infinite alternate;
        }

        @keyframes colorChange {
            0% { background-color: #8a2be2; }
            25% { background-color: #ff6b6b; }
            50% { background-color: #4ecdc4; }
            75% { background-color: #ffd166; }
            100% { background-color: #06d6a0; }
        }

        @keyframes float {
            0% {
                transform: translate(0, 0) rotate(0deg);
            }
            33% {
                transform: translate(30px, -50px) rotate(120deg);
            }
            66% {
                transform: translate(-20px, 20px) rotate(240deg);
            }
            100% {
                transform: translate(0, 0) rotate(360deg);
            }
        }

        .error-message {
            color: #ff6b6b;
            text-align: center;
            margin-top: 15px;
            font-size: 0.9rem;
            min-height: 20px;
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .error-message.show {
            opacity: 1;
        }

        .footer {
            text-align: center;
            margin-top: 30px;
            font-size: 0.9rem;
            opacity: 0.7;
        }

        .color-highlight {
            animation: randomColor 8s infinite;
            padding: 2px 5px;
            border-radius: 4px;
        }

        @keyframes randomColor {
            0% { background-color: rgba(138, 43, 226, 0.3); }
            25% { background-color: rgba(255, 107, 107, 0.3); }
            50% { background-color: rgba(78, 205, 196, 0.3); }
            75% { background-color: rgba(255, 209, 102, 0.3); }
            100% { background-color: rgba(6, 214, 160, 0.3); }
        }

        @media (max-width: 480px) {
            .login-card {
                padding: 30px 20px;
            }
            
            .cafe-name {
                font-size: 2.2rem;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="login-card">
            <div class="particles" id="particles"></div>
            
            <div class="header">
                <h1 class="cafe-name">Moonlight Cafe</h1>
                <p class="subtitle">Admin <span class="highlight">Portal</span></p>
            </div>
            
            <form action="/Moonlight_Cafe/admin_data" method="post" id="loginForm">
                <div class="form-group">
                    <div class="input-container">
                        <input type="text" name="adminname" id="adminname" placeholder="Admin ID" autocomplete="off">
                        <i class="fas fa-user input-icon"></i>
                    </div>
                </div>
                
                <div class="form-group">
                    <div class="input-container">
                        <input type="password" name="adminpassword" id="adminpassword" placeholder="Password">
                        <i class="fas fa-lock input-icon"></i>
                    </div>
                </div>
                
                <button type="submit" class="btn-login">
                    <span>Login to Dashboard</span>
                </button>
                
                <div class="error-message" id="errorMessage"></div>
            </form>
            
            <div class="footer">
                <p>Secure <span class="color-highlight">Admin Access</span> Only</p>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const form = document.getElementById('loginForm');
            const errorMessage = document.getElementById('errorMessage');
            const particlesContainer = document.getElementById('particles');
            const root = document.documentElement;
            
            // Create floating particles
            for (let i = 0; i < 15; i++) {
                const particle = document.createElement('div');
                particle.classList.add('particle');
                particle.classList.add('color-change');
                
                // Random properties
                const size = Math.random() * 20 + 5;
                const posX = Math.random() * 100;
                const posY = Math.random() * 100;
                const animationDuration = Math.random() * 20 + 10;
                const animationDelay = Math.random() * 10;
                
                particle.style.width = `${size}px`;
                particle.style.height = `${size}px`;
                particle.style.left = `${posX}%`;
                particle.style.top = `${posY}%`;
                particle.style.animationDuration = `${animationDuration}s`;
                particle.style.animationDelay = `-${animationDelay}s`;
                
                particlesContainer.appendChild(particle);
            }
            
            // Dynamic color changing for highlights
            function updateColors() {
                const hue1 = Math.floor(Math.random() * 360);
                const hue2 = (hue1 + 120) % 360;
                const hue3 = (hue1 + 240) % 360;
                
                root.style.setProperty('--primary-color', `hsl(${hue1}, 70%, 60%)`);
                root.style.setProperty('--secondary-color', `hsl(${hue2}, 70%, 60%)`);
                root.style.setProperty('--accent-color', `hsl(${hue3}, 70%, 60%)`);
            }
            
            // Change colors every 5 seconds
            setInterval(updateColors, 5000);
            
            // Form validation
            form.addEventListener('submit', function(e) {
                e.preventDefault();
                
                const username = document.getElementById('adminname').value.trim();
                const password = document.getElementById('adminpassword').value.trim();
                
                // Simple validation
                if (username === '' || password === '') {
                    showError('Please fill in all fields');
                    return;
                }
                
                // If validation passes, submit the form
                this.submit();
            });
            
            function showError(message) {
                errorMessage.textContent = message;
                errorMessage.classList.add('show');
                
                // Hide error after 5 seconds
                setTimeout(() => {
                    errorMessage.classList.remove('show');
                }, 5000);
            }
            
            // Add some interactive effects
            const loginBtn = document.querySelector('.btn-login');
            loginBtn.addEventListener('mousedown', function() {
                this.style.transform = 'scale(0.98)';
            });
            
            loginBtn.addEventListener('mouseup', function() {
                this.style.transform = '';
            });
            
            loginBtn.addEventListener('mouseleave', function() {
                this.style.transform = '';
            });
            
            // Input focus effects
            const inputs = document.querySelectorAll('input');
            inputs.forEach(input => {
                input.addEventListener('focus', function() {
                    this.parentElement.parentElement.classList.add('focused');
                });
                
                input.addEventListener('blur', function() {
                    this.parentElement.parentElement.classList.remove('focused');
                });
            });
        });
    </script>
</body>
</html>