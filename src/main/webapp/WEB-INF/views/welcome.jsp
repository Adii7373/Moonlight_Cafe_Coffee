<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"  isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Moonlight Cafe | Premium Coffee Experience</title>
    <meta name="description" content="Experience the finest coffee under the moonlight. Crafted with passion, served with perfection.">
    <link rel="stylesheet" href="staticfiles/Css/welcome.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
</head>
<body>
    <!-- Loading Screen -->
    <div class="loading-screen" id="loadingScreen">
        <div class="loading-content">
            <div class="moon-loader">
                <div class="moon">
                    <div class="crater"></div>
                    <div class="crater"></div>
                    <div class="crater"></div>
                </div>
                <div class="coffee-steam">
                    <div class="steam"></div>
                    <div class="steam"></div>
                    <div class="steam"></div>
                </div>
            </div>
            <h2 class="loading-text">Brewing Your Experience</h2>
        </div>
    </div>

    <!-- Animated Background -->
    <div class="animated-bg">
        <div class="stars"></div>
        <div class="twinkling"></div>
        <div class="floating-coffee-beans"></div>
        <div class="coffee-steam-animation"></div>
        <div class="sparkle-overlay"></div>
    </div>

    <div class="container">
        <!-- Header Section -->
        <header class="header">
            <div class="logo">
                <div class="logo-icon">
                    <i class="fas fa-moon"></i>
                </div>
                <span class="logo-text">Moonlight Cafe</span>
            </div>
            <div class="user-info">
                <span class="welcome-text">Welcome, ${fullname}!</span>
                <div class="user-actions">
                    <form action="logout" method="post" class="logout-form">
                        <button type="submit" class="logout-btn">
                            <i class="fas fa-sign-out-alt"></i> Logout
                        </button>
                    </form>
                    <a href="dashboard" class="skip-btn">
                        <i class="fas fa-arrow-right"></i> Skip to Dashboard
                    </a>
                </div>
            </div>
        </header>

        <!-- Hero Section -->
        <section class="hero">
            <div class="hero-content">
                <div class="hero-text-content">
                    <div class="hero-badge">
                        <span>Premium Experience</span>
                    </div>
                    <h1 class="hero-title">
                        <span class="title-line">Sip the</span>
                        <span class="title-highlight">Moonlight</span>
                        <span class="title-line">Experience</span>
                    </h1>
                    <p class="hero-subtitle">Crafted with passion, served with perfection under the moonlight. Every cup tells a story of quality and dedication.</p>
                    <div class="cta-buttons">
                        <button class="btn btn-primary" id="exploreBtn">
                            <span>EXPLORE COFFEES</span>
                            <i class="fas fa-arrow-right"></i>
                        </button>
                        <button class="btn btn-secondary" id="aboutBtn">
                            <span>OUR STORY</span>
                            <i class="fas fa-history"></i>
                        </button>
                    </div>
                    <div class="hero-stats">
                        <div class="stat">
                            <span class="stat-number">50+</span>
                            <span class="stat-label">Coffee Varieties</span>
                        </div>
                        <div class="stat">
                            <span class="stat-number">24/7</span>
                            <span class="stat-label">Service</span>
                        </div>
                        <div class="stat">
                            <span class="stat-number">1000+</span>
                            <span class="stat-label">Happy Customers</span>
                        </div>
                    </div>
                </div>
            </div>
            <div class="hero-visual">
                <div class="moonlight-visual">
                    <div class="floating-moon">
                        <div class="moon">
                            <div class="moon-crater"></div>
                            <div class="moon-crater"></div>
                            <div class="moon-crater"></div>
                            <div class="moon-glow"></div>
                        </div>
                    </div>
                    <div class="coffee-cup-visual">
                        <div class="elegant-cup">
                            <div class="cup-top"></div>
                            <div class="cup-body">
                                <div class="coffee-liquid"></div>
                                <div class="foam-layer"></div>
                                <div class="foam-bubbles">
                                    <div class="bubble"></div>
                                    <div class="bubble"></div>
                                    <div class="bubble"></div>
                                </div>
                            </div>
                            <div class="cup-handle"></div>
                        </div>
                        <div class="visual-steam">
                            <div class="steam-line"></div>
                            <div class="steam-line"></div>
                            <div class="steam-line"></div>
                        </div>
                    </div>
                    <div class="floating-coffee-bean"></div>
                    <div class="floating-coffee-bean"></div>
                    <div class="floating-coffee-bean"></div>
                </div>
            </div>
        </section>

        <!-- Coffee Gallery Section -->
        <section class="coffee-gallery" id="coffeeGallery">
            <div class="section-header">
                <h2 class="section-title">Our Premium Collection</h2>
                <p class="section-subtitle">Discover our handcrafted coffee selections, each with a unique story and flavor profile.</p>
            </div>
            <div class="gallery-grid">
                <div class="coffee-card" data-coffee="espresso">
                    <div class="card-image">
                        <img src="staticfiles/Images/welcomecoffee/esperso.jpg" alt="Espresso" loading="lazy">
                        <div class="card-badge">Bestseller</div>
                        <div class="card-overlay">
                            <div class="card-content">
                                <h3>Espresso</h3>
                                <p>Rich & Bold Italian Classic</p>
                                <div class="card-footer">
                                    <span class="price">₹180</span>
                                    <div class="rating">
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star-half-alt"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="coffee-card" data-coffee="latte">
                    <div class="card-image">
                        <img src="staticfiles/Images/welcomecoffee/lattee.png" alt="Latte" loading="lazy">
                        <div class="card-overlay">
                            <div class="card-content">
                                <h3>Caramel Latte</h3>
                                <p>Creamy & Smooth with Caramel</p>
                                <div class="card-footer">
                                    <span class="price">₹220</span>
                                    <div class="rating">
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="coffee-card" data-coffee="macchiato">
                    <div class="card-image">
                        <img src="staticfiles/Images/welcomecoffee/macchiato.png" alt="Macchiato" loading="lazy">
                        <div class="card-badge">New</div>
                        <div class="card-overlay">
                            <div class="card-content">
                                <h3>Macchiato</h3>
                                <p>Layered Perfection</p>
                                <div class="card-footer">
                                    <span class="price">₹200</span>
                                    <div class="rating">
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="far fa-star"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="coffee-card" data-coffee="mocha">
                    <div class="card-image">
                        <img src="staticfiles/Images/welcomecoffee/mocha2.jpg" alt="Mocha" loading="lazy">
                        <div class="card-overlay">
                            <div class="card-content">
                                <h3>Chocolate Mocha</h3>
                                <p>Chocolate Bliss Delight</p>
                                <div class="card-footer">
                                    <span class="price">₹240</span>
                                    <div class="rating">
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star-half-alt"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="coffee-card" data-coffee="luna">
                    <div class="card-image">
                        <img src="staticfiles/Images/welcomecoffee/luna.jpg" alt="Luna" loading="lazy">
                        <div class="card-badge">Signature</div>
                        <div class="card-overlay">
                            <div class="card-content">
                                <h3>Luna Special</h3>
                                <p>Moonlight Magic Blend</p>
                                <div class="card-footer">
                                    <span class="price">₹280</span>
                                    <div class="rating">
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="coffee-card" data-coffee="starrynight">
                    <div class="card-image">
                        <img src="staticfiles/Images/welcomecoffee/starrynight.jpeg" alt="Starry Night" loading="lazy">
                        <div class="card-overlay">
                            <div class="card-content">
                                <h3>Starry Night</h3>
                                <p>Celestial Premium Blend</p>
                                <div class="card-footer">
                                    <span class="price">₹260</span>
                                    <div class="rating">
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                        <i class="fas fa-star"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Coffee Details Modal -->
        <div id="coffeeModal" class="modal">
            <div class="modal-content">
                <span class="close-modal">&times;</span>
                <div class="modal-body">
                    <div class="modal-image">
                        <img id="modalImg" src="" alt="">
                    </div>
                    <div class="modal-info">
                        <h2 id="modalTitle"></h2>
                        <p id="modalDescription"></p>
                        <div class="coffee-details">
                            <div class="detail-item">
                                <i class="fas fa-temperature-full"></i>
                                <span>Serve Hot/Iced</span>
                            </div>
                            <div class="detail-item">
                                <i class="fas fa-clock"></i>
                                <span>Brew Time: 3-5 mins</span>
                            </div>
                            <div class="detail-item">
                                <i class="fas fa-star"></i>
                                <span>Premium Quality Beans</span>
                            </div>
                        </div>
                        <div class="modal-price-section">
                            <span class="modal-price" id="modalPrice"></span>
                             
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- About Section -->
        <section class="about-section" id="aboutSection">
            <div class="about-content">
                <div class="about-text">
                    <div class="section-header">
                        <h2 class="section-title">Our Celestial Story</h2>
                        <p class="section-subtitle">From a dream to reality - our journey in crafting the perfect coffee experience.</p>
                    </div>
                    <div class="about-story">
                        <p>Moonlight Cafe was invented in 2025 by Prof. Aditya Arun Kalyankar. We decided to revolutionize the Indian coffee scene by bringing world-class coffee products to India.</p>
                        <p>Our mission is to create a celestial coffee experience that transports you to a world of flavor and aroma under the moonlight. Every bean is carefully selected, every cup is crafted with precision.</p>
                    </div>
                    
                    <!-- Enhanced Address Section -->
                    <div class="address-card">
                        <div class="address-header">
                            <i class="fas fa-map-marker-alt"></i>
                            <h3>Visit Our Celestial Haven</h3>
                        </div>
                        <div class="address-details">
                            <div class="address-item">
                                <i class="fas fa-store"></i>
                                <div>
                                    <strong>Moonlight Cafe</strong>
                                    <p>Nirmal Nagar, Gadekar Chowk</p>
                                    <p>Savedi, Ahmednagar - 414003</p>
                                </div>
                            </div>
                            <div class="address-item">
                                <i class="fas fa-clock"></i>
                                <div>
                                    <strong>Opening Hours</strong>
                                    <p>Monday - Sunday: Open Cafe</p>
                                    <p>Moonlight Hours: 24/7 available</p>
                                </div>
                            </div>
                            <div class="address-item">
                                <i class="fas fa-phone"></i>
                                <div>
                                    <strong>Contact Us</strong>
                                    <p>+91 98765 43210</p>
                                    <p>hello@moonlightcafe.com</p>
                                </div>
                            </div>
                        </div>
                        
                    </div>
                </div>
                <div class="about-image">
                    <div class="image-container">
                        <div class="floating-elements">
                            <div class="floating-element element-1"><i class="fas fa-coffee"></i></div>
                            <div class="floating-element element-2"><i class="fas fa-moon"></i></div>
                            <div class="floating-element element-3"><i class="fas fa-star"></i></div>
                            <div class="floating-element element-4"><i class="fas fa-heart"></i></div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Features Section -->
        <section class="features-section">
            <div class="section-header">
                <h2 class="section-title">Why Choose Moonlight Cafe</h2>
                <p class="section-subtitle">Experience the difference with our premium offerings and exceptional service.</p>
            </div>
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-seedling"></i>
                    </div>
                    <h3>Fresh Beans</h3>
                    <p>Daily roasted premium coffee beans sourced from finest plantations around the world.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-clock"></i>
                    </div>
                    <h3>24/7 Service</h3>
                    <p>Always here for your coffee cravings under the moonlight. Anytime, anywhere.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-crown"></i>
                    </div>
                    <h3>Premium Quality</h3>
                    <p>Expertly crafted by our master baristas with love and attention to detail.</p>
                </div>
                 <div class="feature-card">
                 <div class="feature-icon">
                <i class="fas fa-comment-dots"></i>
                 </div>
                 <h3>Live Support</h3>
                <p>Real-time communication with staff for quick requests and special orders.</p>
                </div>
            </div>
        </section>

        <!-- Footer -->
        <footer class="footer">
            <div class="footer-content">
                <div class="footer-brand">
                    <div class="logo">
                        <div class="logo-icon">
                            <i class="fas fa-moon"></i>
                        </div>
                        <span class="logo-text">Moonlight Cafe</span>
                    </div>
                    <p>Experience coffee like never before under the moonlight.</p>
                    <div class="social-links">
                        <a href="#"><i class="fab fa-facebook-f"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-whatsapp"></i></a>
                    </div>
                </div>
                <div class="footer-links">
                    <div class="footer-column">
                        <h4>Quick Links</h4>
                        <a href="#coffeeGallery">Our Coffees</a>
                        <a href="#aboutSection">About Us</a>
                        <a href="dashboard">Dashboard</a>
                        
                    </div>
                    <div class="footer-column">
                    
                    </div>
                    <div class="footer-column">
                        <h4>Contact Info</h4>
                        <p><i class="fas fa-map-marker-alt"></i> Ahmednagar, India</p>
                        <p><i class="fas fa-phone"></i> +91 98765 43210</p>
                        <p><i class="fas fa-envelope"></i> hello@moonlightcafe.com</p>
                    </div>
                </div>
            </div>
            <div class="footer-bottom">
                <p> 2025 Moonlight Cafe <i class="fas fa-heart"></i> by Prof. Aditya Arun Kalyankar</p>
            </div>
        </footer>
    </div>

    <!-- Floating Notification -->
    <div id="notification" class="notification">
        <div class="notification-content">
            <i class="fas fa-mug-hot"></i>
            <span id="notificationText"></span>
        </div>
    </div>

    <!-- Scroll to Top Button -->
    <button id="scrollToTop" class="scroll-to-top">
        <i class="fas fa-chevron-up"></i>
    </button>

    <script src="staticfiles/Js/welcome.js"></script>
</body>
</html>