<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login Form - Moonlight Cafe</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <style>
    @charset "UTF-8";

    /* Reset and Base Styles */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    /* Full page styles for welcome page */
    body {
        margin: 0;
        min-height: 100vh;
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #0c0c1a 0%, #1a1a2e 50%, #16213e 100%);
        overflow-x: hidden;
        color: #ffffff;
    }

    /* Advanced Animated Background */
    .animated-bg {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        z-index: -1;
        overflow: hidden;
    }

    .moonlight-bg {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: 
            radial-gradient(circle at 20% 80%, rgba(120, 119, 198, 0.3) 0%, transparent 50%),
            radial-gradient(circle at 80% 20%, rgba(255, 255, 255, 0.1) 0%, transparent 50%),
            radial-gradient(circle at 40% 40%, rgba(120, 119, 198, 0.2) 0%, transparent 50%);
        animation: bgPulse 8s ease-in-out infinite;
    }

    .floating-coffee-beans {
        position: absolute;
        width: 100%;
        height: 100%;
        background-image: 
            radial-gradient(circle at 10% 20%, rgba(139, 69, 19, 0.1) 2px, transparent 0),
            radial-gradient(circle at 90% 60%, rgba(101, 67, 33, 0.1) 3px, transparent 0),
            radial-gradient(circle at 50% 80%, rgba(139, 69, 19, 0.1) 2px, transparent 0),
            radial-gradient(circle at 30% 10%, rgba(101, 67, 33, 0.1) 3px, transparent 0);
        background-size: 200px 200px;
        animation: floatBeans 20s linear infinite;
    }

    .coffee-steam-animation {
        position: absolute;
        width: 100%;
        height: 100%;
        opacity: 0.1;
    }

    .sparkle-overlay {
        position: absolute;
        width: 100%;
        height: 100%;
        background-image: radial-gradient(circle at 50% 50%, rgba(255, 255, 255, 0.8) 1px, transparent 0);
        background-size: 50px 50px;
        animation: sparkle 4s linear infinite;
    }

    /* Particle Container */
    .particles-container {
        position: absolute;
        width: 100%;
        height: 100%;
        overflow: hidden;
    }

    .particle {
        position: absolute;
        background: rgba(236, 177, 118, 0.6);
        border-radius: 50%;
        animation: floatParticle 15s infinite linear;
    }

    /* Advanced Animations */
    @keyframes bgPulse {
        0%, 100% { opacity: 0.5; transform: scale(1); }
        50% { opacity: 0.8; transform: scale(1.02); }
    }

    @keyframes floatBeans {
        0% { transform: translateY(0px) rotate(0deg); }
        100% { transform: translateY(-100px) rotate(360deg); }
    }

    @keyframes sparkle {
        0% { opacity: 0; transform: scale(0.8); }
        50% { opacity: 0.3; transform: scale(1.2); }
        100% { opacity: 0; transform: scale(0.8); }
    }

    @keyframes floatParticle {
        0% { transform: translateY(100vh) rotate(0deg); opacity: 0; }
        10% { opacity: 0.7; }
        90% { opacity: 0.7; }
        100% { transform: translateY(-100px) rotate(360deg); opacity: 0; }
    }

    @keyframes slideInFromLeft {
        0% { transform: translateX(-100px); opacity: 0; }
        100% { transform: translateX(0); opacity: 1; }
    }

    @keyframes slideInFromRight {
        0% { transform: translateX(100px); opacity: 0; }
        100% { transform: translateX(0); opacity: 1; }
    }

    @keyframes fadeInUp {
        0% { transform: translateY(30px); opacity: 0; }
        100% { transform: translateY(0); opacity: 1; }
    }

    @keyframes pulseGlow {
        0%, 100% { box-shadow: 0 0 5px rgba(236, 177, 118, 0.4); }
        50% { box-shadow: 0 0 20px rgba(236, 177, 118, 0.8); }
    }

    @keyframes shake {
        0%, 100% { transform: translateX(0); }
        10%, 30%, 50%, 70%, 90% { transform: translateX(-5px); }
        20%, 40%, 60%, 80% { transform: translateX(5px); }
    }

    /* Admin Button */
    .admin-btn {
        position: fixed;
        top: 20px;
        right: 20px;
        z-index: 100;
        background: rgba(255, 255, 255, 0.1);
        backdrop-filter: blur(10px);
        border: 1px solid rgba(255, 255, 255, 0.2);
        border-radius: 50px;
        padding: 10px 20px;
        color: #ECB176;
        text-decoration: none;
        font-weight: 600;
        font-size: 0.9rem;
        display: flex;
        align-items: center;
        gap: 8px;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        animation: fadeInUp 1s ease-out 0.5s both;
    }

    .admin-btn:hover {
        background: rgba(236, 177, 118, 0.2);
        transform: translateY(-3px);
        box-shadow: 0 6px 20px rgba(236, 177, 118, 0.3);
    }

    .admin-btn i {
        font-size: 1rem;
    }

    /* Login Form Container */
    .login-container {
        display: flex;
        min-height: 100vh;
        width: 100%;
        position: relative;
        z-index: 1;
    }

    /* Left: Image Section */
    .left-side {
        flex: 1;
        position: relative;
        overflow: hidden;
        display: flex;
        align-items: center;
        justify-content: center;
        animation: slideInFromLeft 1s ease-out;
    }

    .left-side img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        position: absolute;
        top: 0;
        left: 0;
        transition: transform 0.5s ease;
    }

    .left-side:hover img {
        transform: scale(1.05);
    }

    .image-overlay {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: linear-gradient(135deg, rgba(12, 12, 26, 0.7) 0%, rgba(26, 26, 46, 0.5) 100%);
        z-index: 1;
        transition: background 0.5s ease;
    }

    .left-side:hover .image-overlay {
        background: linear-gradient(135deg, rgba(12, 12, 26, 0.5) 0%, rgba(26, 26, 46, 0.3) 100%);
    }

    .welcome-content {
        position: relative;
        z-index: 2;
        text-align: center;
        padding: 2rem;
        max-width: 500px;
        animation: fadeInUp 1s ease-out 0.3s both;
    }

    .cafe-logo {
        display: flex;
        flex-direction: column;
        align-items: center;
        gap: 1rem;
        margin-bottom: 2rem;
    }

    .cafe-logo h1 {
        font-size: 3rem;
        font-weight: 700;
        background: linear-gradient(135deg, #ECB176, #ffffff, #ECB176);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        margin: 0;
        text-shadow: 0 0 10px rgba(236, 177, 118, 0.3);
        position: relative;
    }

    .cafe-logo h1::after {
        content: '';
        position: absolute;
        bottom: -10px;
        left: 50%;
        transform: translateX(-50%);
        width: 100px;
        height: 3px;
        background: linear-gradient(90deg, transparent, #ECB176, transparent);
        animation: pulseGlow 2s infinite;
    }

    .tagline {
        font-size: 1.3rem;
        color: #cccccc;
        font-style: italic;
        margin: 0;
        opacity: 0;
        animation: fadeInUp 1s ease-out 0.6s both;
    }

    /* Animated Coffee Cup */
    .coffee-cup {
        position: relative;
        width: 80px;
        height: 60px;
        margin: 2rem auto;
        opacity: 0;
        animation: fadeInUp 1s ease-out 0.9s both;
    }

    .cup {
        width: 60px;
        height: 40px;
        background: linear-gradient(to bottom, #8B4513, #6b3e10);
        border-radius: 0 0 30px 30px;
        position: relative;
        overflow: hidden;
    }

    .cup::before {
        content: '';
        position: absolute;
        top: -10px;
        left: 0;
        width: 60px;
        height: 20px;
        background: #8B4513;
        border-radius: 50%;
    }

    .cup::after {
        content: '';
        position: absolute;
        top: -5px;
        right: -15px;
        width: 20px;
        height: 30px;
        border: 5px solid #8B4513;
        border-left: none;
        border-radius: 0 20px 20px 0;
    }

    .coffee {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: linear-gradient(to bottom, #4b3832, #7b5544);
        border-radius: 0 0 30px 30px;
        overflow: hidden;
    }

    .coffee::after {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 10px;
        background: #dbc1ac;
        border-radius: 50%;
    }

    .steam {
        position: absolute;
        top: -20px;
        left: 50%;
        transform: translateX(-50%);
    }

    .steam span {
        display: block;
        width: 8px;
        height: 20px;
        background: rgba(255, 255, 255, 0.6);
        border-radius: 50%;
        position: absolute;
        bottom: 0;
        animation: steamRise 3s infinite ease-out;
    }

    .steam span:nth-child(1) { left: 10px; animation-delay: 0.2s; }
    .steam span:nth-child(2) { left: 30px; animation-delay: 0.4s; }
    .steam span:nth-child(3) { left: 50px; animation-delay: 0.6s; }

    @keyframes steamRise {
        0% { transform: translateY(0) scale(1); opacity: 0; }
        50% { opacity: 0.6; }
        100% { transform: translateY(-40px) scale(1.5); opacity: 0; }
    }

    /* Right: Form Section */
    .right-side {
        flex: 1;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 2rem;
        background: rgba(255, 255, 255, 0.05);
        backdrop-filter: blur(10px);
        animation: slideInFromRight 1s ease-out;
    }

    .form-wrapper {
        width: 100%;
        max-width: 450px;
        animation: fadeInUp 1s ease-out 0.3s both;
    }

    .page-title {
        font-size: 2.5rem;
        font-weight: 700;
        margin-bottom: 0.5rem;
        color: #ECB176;
        text-shadow: 0 0 10px rgba(236, 177, 118, 0.3);
    }

    .page-subtitle {
        color: #cccccc;
        margin-bottom: 2rem;
        font-size: 1.1rem;
        opacity: 0;
        animation: fadeInUp 1s ease-out 0.6s both;
    }

    .form-card {
        background: rgba(255, 255, 255, 0.08);
        border-radius: 20px;
        padding: 2rem;
        border: 1px solid rgba(255, 255, 255, 0.1);
        margin-bottom: 2rem;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        transition: all 0.3s ease;
        opacity: 0;
        animation: fadeInUp 1s ease-out 0.9s both;
    }

    .form-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 15px 40px rgba(0, 0, 0, 0.3);
        background: rgba(255, 255, 255, 0.1);
    }

    .input-group {
        margin-bottom: 1.5rem;
        position: relative;
    }

    .styled-input {
        width: 100%;
        padding: 1rem 1rem 1rem 3rem;
        background: rgba(255, 255, 255, 0.1);
        border: 2px solid rgba(255, 255, 255, 0.2);
        border-radius: 12px;
        color: #ffffff;
        font-family: 'Poppins', sans-serif;
        font-size: 1rem;
        transition: all 0.3s ease;
    }

    .styled-input::placeholder {
        color: rgba(255, 255, 255, 0.6);
    }

    .styled-input:focus {
        outline: none;
        border-color: #ECB176;
        background: rgba(255, 255, 255, 0.15);
        box-shadow: 0 0 0 3px rgba(236, 177, 118, 0.2);
        animation: pulseGlow 2s infinite;
    }

    .styled-input.error {
        border-color: #e74c3c;
        animation: shake 0.5s ease-in-out;
    }

    .styled-input.valid {
        border-color: #2ecc71;
    }

    .input-icon {
        position: absolute;
        left: 1rem;
        top: 50%;
        transform: translateY(-50%);
        color: rgba(255, 255, 255, 0.7);
        transition: all 0.3s ease;
    }

    .styled-input:focus + .input-icon {
        color: #ECB176;
        transform: translateY(-50%) scale(1.1);
    }

    .password-container {
        position: relative;
    }

    .toggle-icon {
        position: absolute;
        right: 1rem;
        top: 50%;
        transform: translateY(-50%);
        color: rgba(255, 255, 255, 0.7);
        cursor: pointer;
        transition: all 0.3s ease;
    }

    .toggle-icon:hover {
        color: #ECB176;
        transform: translateY(-50%) scale(1.1);
    }

    .error-message {
        color: #e74c3c;
        font-size: 0.85rem;
        margin-top: 0.5rem;
        display: none;
        animation: fadeInUp 0.3s ease-out;
    }

    .error-message.show {
        display: block;
    }

    .login-btn {
        width: 100%;
        padding: 1rem;
        background: linear-gradient(135deg, #ECB176, #ff9a3c);
        color: #1a1a2e;
        border: none;
        border-radius: 12px;
        font-family: 'Poppins', sans-serif;
        font-weight: 600;
        font-size: 1rem;
        cursor: pointer;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 0.5rem;
        position: relative;
        overflow: hidden;
    }

    .login-btn::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.4), transparent);
        transition: left 0.5s;
    }

    .login-btn:hover::before {
        left: 100%;
    }

    .login-btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 10px 25px rgba(236, 177, 118, 0.4);
    }

    .login-btn:active {
        transform: translateY(-1px);
    }

    .register-section {
        text-align: center;
        color: #cccccc;
        opacity: 0;
        animation: fadeInUp 1s ease-out 1.2s both;
    }

    .register-section p {
        margin-bottom: 0.5rem;
    }

    .register-link {
        color: #ECB176;
        text-decoration: none;
        font-weight: 600;
        display: inline-flex;
        align-items: center;
        gap: 0.5rem;
        transition: all 0.3s ease;
        position: relative;
    }

    .register-link::after {
        content: '';
        position: absolute;
        bottom: -2px;
        left: 0;
        width: 0;
        height: 2px;
        background: #ECB176;
        transition: width 0.3s ease;
    }

    .register-link:hover {
        color: #ffffff;
        transform: translateX(5px);
    }

    .register-link:hover::after {
        width: 100%;
    }

    /* Loading Animation */
    .loading {
        display: none;
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(12, 12, 26, 0.9);
        z-index: 1000;
        justify-content: center;
        align-items: center;
        flex-direction: column;
    }

    .loading.show {
        display: flex;
        animation: fadeIn 0.3s ease-out;
    }

    .loading-spinner {
        width: 60px;
        height: 60px;
        border: 5px solid rgba(236, 177, 118, 0.3);
        border-top: 5px solid #ECB176;
        border-radius: 50%;
        animation: spin 1s linear infinite;
        margin-bottom: 1rem;
    }

    .loading-text {
        color: #ECB176;
        font-size: 1.2rem;
    }

    @keyframes spin {
        0% { transform: rotate(0deg); }
        100% { transform: rotate(360deg); }
    }

    @keyframes fadeIn {
        0% { opacity: 0; }
        100% { opacity: 1; }
    }

    /* Success Animation */
    .success-checkmark {
        width: 80px;
        height: 80px;
        margin: 0 auto;
        position: relative;
    }

    .check-icon {
        width: 80px;
        height: 80px;
        position: relative;
        border-radius: 50%;
        box-sizing: content-box;
        border: 4px solid #2ecc71;
    }

    .check-icon::before {
        top: 3px;
        left: -2px;
        width: 30px;
        transform-origin: 100% 50%;
        border-radius: 100px 0 0 100px;
    }

    .check-icon::after {
        top: 0;
        left: 30px;
        width: 60px;
        transform-origin: 0 50%;
        border-radius: 0 100px 100px 0;
        animation: rotate-circle 4.25s ease-in;
    }

    .check-icon::before, .check-icon::after {
        content: '';
        height: 100px;
        position: absolute;
        background: transparent;
        transform: rotate(-45deg);
    }

    .icon-line {
        height: 5px;
        background-color: #2ecc71;
        display: block;
        border-radius: 2px;
        position: absolute;
        z-index: 10;
    }

    .icon-line.line-tip {
        top: 46px;
        left: 14px;
        width: 25px;
        transform: rotate(45deg);
        animation: icon-line-tip 0.75s;
    }

    .icon-line.line-long {
        top: 38px;
        right: 8px;
        width: 47px;
        transform: rotate(-45deg);
        animation: icon-line-long 0.75s;
    }

    @keyframes rotate-circle {
        0% { transform: rotate(-45deg); }
        5% { transform: rotate(-45deg); }
        12% { transform: rotate(-405deg); }
        100% { transform: rotate(-405deg); }
    }

    @keyframes icon-line-tip {
        0% { width: 0; left: 1px; top: 19px; }
        54% { width: 0; left: 1px; top: 19px; }
        70% { width: 50px; left: -8px; top: 37px; }
        84% { width: 17px; left: 21px; top: 48px; }
        100% { width: 25px; left: 14px; top: 45px; }
    }

    @keyframes icon-line-long {
        0% { width: 0; right: 46px; top: 54px; }
        65% { width: 0; right: 46px; top: 54px; }
        84% { width: 55px; right: 0px; top: 35px; }
        100% { width: 47px; right: 8px; top: 38px; }
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .login-container {
            flex-direction: column;
        }
        
        .left-side {
            min-height: 40vh;
        }
        
        .right-side {
            min-height: 60vh;
        }
        
        .cafe-logo h1 {
            font-size: 2rem;
        }
        
        .tagline {
            font-size: 1rem;
        }
        
        .page-title {
            font-size: 2rem;
        }
        
        .form-card {
            padding: 1.5rem;
        }
        
        .admin-btn {
            top: 15px;
            right: 15px;
            padding: 8px 16px;
            font-size: 0.8rem;
        }
    }

    @media (max-width: 480px) {
        .right-side {
            padding: 1rem;
        }
        
        .form-wrapper {
            max-width: 100%;
        }
        
        .page-title {
            font-size: 1.8rem;
        }
        
        .form-card {
            padding: 1rem;
        }
        
        .styled-input {
            padding: 0.8rem 0.8rem 0.8rem 2.5rem;
        }
        
        .input-icon, .toggle-icon {
            font-size: 0.9rem;
        }
        
        .admin-btn {
            top: 10px;
            right: 10px;
            padding: 6px 12px;
            font-size: 0.7rem;
        }
    }
  </style>
</head>
<body>
  <!-- Animated Background -->
  <div class="animated-bg">
    <div class="moonlight-bg"></div>
    <div class="floating-coffee-beans"></div>
    <div class="coffee-steam-animation"></div>
    <div class="sparkle-overlay"></div>
    <div class="particles-container" id="particles"></div>
  </div>

  <!-- Admin Button -->
  <a href="admin_data" class="admin-btn">
    <i class="fas fa-user-shield"></i>
    Admin
  </a>

  <!-- Loading Animation -->
  <div class="loading" id="loading">
    <div class="loading-spinner"></div>
    <div class="loading-text">Brewing your experience...</div>
  </div>

  <form action="login" method="POST" id="loginForm">
    <div class="login-container">
      <!-- Left: image -->
      <div class="left-side">
        <div class="image-overlay"></div>
        <img alt="Coffee-background" src="staticfiles/Images/login_image.png">
        <div class="welcome-content">
          <div class="cafe-logo">
            <h1>Moonlight Cafe</h1>
            <div class="coffee-cup">
              <div class="cup">
                <div class="coffee"></div>
              </div>
              <div class="steam">
                <span></span>
                <span></span>
                <span></span>
              </div>
            </div>
          </div>
          <p class="tagline">Where every sip tells a story</p>
        </div>
      </div>

      <!-- Right: form -->
      <div class="right-side">
        <div class="form-wrapper">
          <h2 class="page-title">Welcome </h2>
          <p class="page-subtitle">Sign in to your account</p>

          <div class="form-card">
            <div class="input-group">
              <input type="text" name="email" id="email" placeholder="Enter Username" class="styled-input" required>
              <div class="input-icon">
                <i class="fas fa-user"></i>
              </div>
              <div class="error-message" id="emailError"></div>
            </div>

            <!-- Password input with icon -->
            <div class="input-group">
              <div class="password-container">
                <input type="password" id="password" name="password" placeholder="Enter Password" class="styled-input" required>
                <div class="input-icon">
                  <i class="fas fa-lock"></i>
                </div>
                <span id="togglePassword" class="toggle-icon">
                  <i class="fas fa-eye" id="eyeIcon"></i>
                </span>
              </div>
              <div class="error-message" id="passwordError"></div>
            </div>

            <button type="submit" class="login-btn">
              <span>Login</span>
              <i class="fas fa-arrow-right"></i>
            </button>
          </div>

          <div class="register-section">
            <p>New to Moonlight Cafe?</p>
            <a href="register" class="register-link">
              Create an account
              <i class="fas fa-arrow-right"></i>
            </a>
          </div>
        </div>
      </div>
    </div>
  </form>

  <!-- JavaScript -->
  <script>
    // Enhanced JavaScript with advanced animations
    document.addEventListener('DOMContentLoaded', function() {
        const togglePassword = document.getElementById('togglePassword');
        const passwordInput = document.getElementById('password');
        const loginForm = document.getElementById('loginForm');
        const emailInput = document.getElementById('email');
        const loading = document.getElementById('loading');
        const particlesContainer = document.getElementById('particles');
        const eyeIcon = document.getElementById('eyeIcon');
        
        // Create floating particles
        function createParticles() {
            const particleCount = 30;
            
            for (let i = 0; i < particleCount; i++) {
                const particle = document.createElement('div');
                particle.classList.add('particle');
                
                // Random properties
                const size = Math.random() * 5 + 2;
                const left = Math.random() * 100;
                const animationDuration = Math.random() * 10 + 10;
                const animationDelay = Math.random() * 5;
                
                particle.style.width = `${size}px`;
                particle.style.height = `${size}px`;
                particle.style.left = `${left}%`;
                particle.style.animationDuration = `${animationDuration}s`;
                particle.style.animationDelay = `${animationDelay}s`;
                
                particlesContainer.appendChild(particle);
            }
        }
        
        // Initialize particles
        createParticles();
        
        // Password toggle functionality
        if (togglePassword && passwordInput) {
            togglePassword.addEventListener('click', function() {
                const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
                passwordInput.setAttribute('type', type);
                
                // Toggle icon
                if (type === 'text') {
                    eyeIcon.classList.remove('fa-eye');
                    eyeIcon.classList.add('fa-eye-slash');
                } else {
                    eyeIcon.classList.remove('fa-eye-slash');
                    eyeIcon.classList.add('fa-eye');
                }
            });
        }

        // Real-time validation
        if (emailInput) {
            emailInput.addEventListener('blur', validateEmail);
            emailInput.addEventListener('input', clearEmailError);
        }

        if (passwordInput) {
            passwordInput.addEventListener('blur', validatePassword);
            passwordInput.addEventListener('input', clearPasswordError);
        }

        // Form submission validation
        if (loginForm) {
            loginForm.addEventListener('submit', function(event) {
                event.preventDefault();
                
                const isEmailValid = validateEmail();
                const isPasswordValid = validatePassword();
                
                if (isEmailValid && isPasswordValid) {
                    // Show loading animation
                    loading.classList.add('show');
                    
                    // Simulate API call
                    setTimeout(function() {
                        // If validation passes, submit the form
                        loginForm.submit();
                    }, 2000);
                }
            });
        }

        function validateEmail() {
            const email = emailInput.value.trim();
            const emailError = document.getElementById('emailError');
            
            if (email === '') {
                showError(emailInput, emailError, 'Username is required');
                return false;
            }
            
            if (email.length < 3) {
                showError(emailInput, emailError, 'Username must be at least 3 characters long');
                return false;
            }
            
            clearError(emailInput, emailError);
            return true;
        }

        function validatePassword() {
            const password = passwordInput.value.trim();
            const passwordError = document.getElementById('passwordError');
            
            if (password === '') {
                showError(passwordInput, passwordError, 'Password is required');
                return false;
            }
            
            if (password.length < 6) {
                showError(passwordInput, passwordError, 'Password must be at least 6 characters long');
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
            input.classList.add('valid');
            errorElement.classList.remove('show');
            errorElement.textContent = '';
        }

        function clearEmailError() {
            const emailError = document.getElementById('emailError');
            if (emailInput.value.trim() !== '') {
                clearError(emailInput, emailError);
            }
        }

        function clearPasswordError() {
            const passwordError = document.getElementById('passwordError');
            if (passwordInput.value.trim() !== '') {
                clearError(passwordInput, passwordError);
            }
        }
        
        // Add interactive hover effects
        const inputs = document.querySelectorAll('.styled-input');
        inputs.forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.classList.add('focused');
            });
            
            input.addEventListener('blur', function() {
                if (this.value === '') {
                    this.parentElement.classList.remove('focused');
                }
            });
        });
        
        // Add parallax effect to background
        document.addEventListener('mousemove', function(e) {
            const moveX = (e.clientX - window.innerWidth / 2) / 25;
            const moveY = (e.clientY - window.innerHeight / 2) / 25;
            
            document.querySelector('.moonlight-bg').style.transform = `translate(${moveX}px, ${moveY}px)`;
        });
    });
  </script>
</body>
</html>