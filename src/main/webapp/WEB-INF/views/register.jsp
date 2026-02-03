<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Register Form - Moonlight Cafe</title>
  <link rel="stylesheet" href="staticfiles/Css/register.css" />
</head>
<body>

<form action="register" method="post" id="registerForm">

  <div class="container">

    <!-- Left: image -->
    <div class="left-side">
      <div class="image-overlay"></div>
      <img alt="Coffee-background" src="staticfiles/Images/bingo.png">
      <div class="welcome-content">
        <div class="cafe-logo">
          <div class="coffee-icon">☕</div>
          <h1>MOONLIGHT CAFE</h1>
          <p class="tagline">Where every sip tells a story</p>
        </div>
        
        <div class="feature-text">
          <h2>Join Our Community</h2>
          <h3>Start Your Coffee Journey</h3>
          <p class="sub-text">Create your account and discover</p>
          <ul class="features-list">
            <li>Exclusive member rewards</li>
            <li>Personalized coffee recommendations</li>
            <li>Early access to new blends</li>
            <li>Special birthday treats</li>
          </ul>
        </div>
      </div>
    </div>

    <!-- Right: form -->
    <div class="right-side">
      <div class="form-wrapper">
        <h2 class="page-title">Create Account</h2>
        <p class="page-subtitle">Join us and start your coffee adventure</p>

        <div class="form-card">
          <div class="input-group">
            <input type="text" name="email" id="email" placeholder="Enter email id" class="styled-input">
            <div class="input-icon">
              <svg width="20" height="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path d="M4 4H20C21.1 4 22 4.9 22 6V18C22 19.1 21.1 20 20 20H4C2.9 20 2 19.1 2 18V6C2 4.9 2.9 4 4 4Z" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                <path d="M22 6L12 13L2 6" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
              </svg>
            </div>
            <div class="error-message" id="emailError"></div>
          </div>

          <div class="input-group">
            <input type="text" name="fullname" id="fullname" placeholder="Enter Full name" class="styled-input">
            <div class="input-icon">
              <svg width="20" height="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path d="M20 21V19C20 17.9391 19.5786 16.9217 18.8284 16.1716C18.0783 15.4214 17.0609 15 16 15H8C6.93913 15 5.92172 15.4214 5.17157 16.1716C4.42143 16.9217 4 17.9391 4 19V21" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                <path d="M12 11C14.2091 11 16 9.20914 16 7C16 4.79086 14.2091 3 12 3C9.79086 3 8 4.79086 8 7C8 9.20914 9.79086 11 12 11Z" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
              </svg>
            </div>
            <div class="error-message" id="fullnameError"></div>
          </div>

          <div class="input-group">
            <input type="tel" name="phonenumber" id="phonenumber" placeholder="Enter Phone number" class="styled-input">
            <div class="input-icon">
              <svg width="20" height="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path d="M22 16.92V19.92C22 20.52 21.53 20.99 20.96 21.08C20.58 21.14 20.2 21.17 19.82 21.17C16.35 21.17 13.01 19.89 10.32 17.68C7.63 15.47 5.71 12.58 4.82 9.3C4.75 9.03 4.75 8.76 4.82 8.49C4.91 7.92 5.38 7.45 5.98 7.45H8.98C9.56 7.45 10.02 7.87 10.12 8.44C10.22 8.99 10.35 9.53 10.52 10.06C10.64 10.45 10.54 10.88 10.26 11.17L9.12 12.31C10.26 14.62 12.06 16.42 14.37 17.56L15.51 16.42C15.8 16.14 16.23 16.04 16.62 16.16C17.15 16.33 17.69 16.46 18.24 16.56C18.81 16.66 19.23 17.12 19.23 17.7L19.22 17.71Z" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
              </svg>
            </div>
            <div class="error-message" id="phoneError"></div>
          </div>

          <!-- Password input with icon -->
          <div class="input-group">
            <div class="password-container">
              <input type="password" id="password" name="password" placeholder="Enter Password" class="styled-input">
              <div class="input-icon">
                   <path d="M19 11H5C3.89543 11 3 11.8954 3 13V20C3 21.1046 3.89543 22 5 22H19C20.1046 22 21 21.1046 21 20V13C21 11.8954 20.1046 11 19 11Z" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                  <path d="M7 11V7C7 5.67392 7.52678 4.40215 8.46447 3.46447C9.40215 2.52678 10.6739 2 12 2C13.3261 2 14.5979 2.52678 15.5355 3.46447C16.4732 4.40215 17 5.67392 17 7V11" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                </svg>
              </div>
              <span id="togglePassword" class="toggle-icon">
                <svg class="eye-open" width="20" height="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg" style="display: none;">
                  <path d="M1 12C1 12 5 4 12 4C19 4 23 12 23 12C23 12 19 20 12 20C5 20 1 12 1 12Z" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                 </svg>
                <svg class="eye-closed" width="20" height="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                  <path d="M14.12 14.12C13.8454 14.4147 13.5141 14.6512 13.1462 14.8151C12.7782 14.9791 12.3809 15.0673 11.9781 15.0744C11.5753 15.0815 11.1752 15.0074 10.8016 14.8565C10.4281 14.7056 10.0887 14.481 9.80385 14.1962C9.51903 13.9113 9.29444 13.5719 9.14355 13.1984C8.99266 12.8248 8.91853 12.4247 8.92563 12.0219C8.93274 11.6191 9.02091 11.2218 9.18488 10.8538C9.34884 10.4859 9.58525 10.1546 9.88 9.88M17.94 17.94C16.2306 19.243 14.1491 19.9649 12 20C5 20 1 12 1 12C2.24389 9.6819 3.96914 7.65661 6.06 6.06L17.94 17.94ZM9.9 4.24C10.5883 4.07888 11.2931 3.99834 12 4C19 4 23 12 23 12C22.393 13.1356 21.6691 14.2047 20.84 15.19L9.9 4.24Z" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                </svg>
              </span>
            </div>
            <div class="error-message" id="passwordError"></div>
          </div>

          <button type="submit" class="register-btn">
            <span>Create Account</span>
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
              <path d="M16 21V19C16 17.9391 15.5786 16.9217 14.8284 16.1716C14.0783 15.4214 13.0609 15 12 15H8C6.93913 15 5.92172 15.4214 5.17157 16.1716C4.42143 16.9217 4 17.9391 4 19V21" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
              <path d="M9 11C11.2091 11 13 9.20914 13 7C13 4.79086 11.2091 3 9 3C6.79086 3 5 4.79086 5 7C5 9.20914 6.79086 11 9 11Z" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
              <path d="M16 11L18 13L22 9" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
            </svg>
          </button>
        </div>

        <div class="login-section">
          <p>Already have an account?</p>
          <a href="login" class="login-link">
            Sign in to your account
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
              <path d="M5 12H19M19 12L12 5M19 12L12 19" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
            </svg>
          </a>
        </div>
      </div>
    </div>
  </div>

</form>

<!-- JavaScript -->
<script src="staticfiles/Js/register.js"></script>

</body>
</html>