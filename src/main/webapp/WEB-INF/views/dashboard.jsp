<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BrewMaster | Premium Coffee Experience</title>
    <link rel="stylesheet" href="staticfiles/Css/dashboarddesign.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* Coffee Modal Styles */
        .coffee-modal {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: 1000;
            display: none;
        }

        .coffee-modal.active {
            display: block;
        }

        .modal-backdrop {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.7);
            backdrop-filter: blur(8px);
        }

        .modal-container {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 90%;
            max-width: 800px;
            max-height: 90vh;
            overflow-y: auto;
        }

        .modal-content {
            background: var(--card-bg);
            border-radius: 24px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            position: relative;
        }

        .close-modal {
            position: absolute;
            top: 20px;
            right: 20px;
            background: rgba(255, 255, 255, 0.1);
            border: none;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            color: white;
            font-size: 20px;
            cursor: pointer;
            z-index: 10;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s ease;
        }

        .close-modal:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: rotate(90deg);
        }

        .modal-body {
            display: flex;
            flex-direction: column;
            padding: 0;
        }

        @media (min-width: 768px) {
            .modal-body {
                flex-direction: row;
            }
        }

        .modal-visual {
            flex: 1;
            min-height: 300px;
            background: linear-gradient(135deg, #4a2c2a 0%, #2c1810 100%);
            border-radius: 24px 24px 0 0;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px;
        }

        @media (min-width: 768px) {
            .modal-visual {
                border-radius: 24px 0 0 24px;
            }
        }

        .modal-image-container {
            width: 100%;
            height: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .modal-image {
            max-width: 100%;
            max-height: 300px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
        }

        .modal-info {
            flex: 1;
            padding: 40px;
        }

        .modal-header {
            margin-bottom: 20px;
        }

        .modal-name {
            font-size: 32px;
            font-weight: 700;
            color: var(--text-primary);
            margin: 0;
        }

        .modal-price {
            font-size: 28px;
            font-weight: 600;
            color: #d4a574;
            margin-bottom: 20px;
        }

        .modal-description {
            font-size: 16px;
            line-height: 1.6;
            color: var(--text-secondary);
            margin-bottom: 30px;
        }

        .modal-actions {
            display: flex;
            gap: 15px;
        }

        .add-to-cart-btn {
            background: linear-gradient(135deg, #8B4513 0%, #D2691E 100%);
            border: none;
            padding: 15px 30px;
            border-radius: 12px;
            color: white;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s ease;
        }

        .add-to-cart-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(139, 69, 19, 0.3);
        }
    </style>
</head>
<body data-theme="dark">
    <!-- Animated Background Elements -->
    <div class="animated-background">
        <div class="floating-coffee-beans">
            <div class="coffee-bean"></div>
            <div class="coffee-bean"></div>
            <div class="coffee-bean"></div>
            <div class="coffee-bean"></div>
            <div class="coffee-bean"></div>
            <div class="coffee-steam"></div>
            <div class="coffee-steam"></div>
            <div class="coffee-steam"></div>
        </div>
        <div class="gradient-orbs">
            <div class="gradient-orb orb-1"></div>
            <div class="gradient-orb orb-2"></div>
            <div class="gradient-orb orb-3"></div>
        </div>
    </div>

    <!-- Top Navigation Bar -->
    <nav class="top-nav">
        <div class="nav-container">
            <!-- Logo Section -->
            <div class="nav-brand">
                <div class="logo-icon">
                    <i class="fas fa-coffee"></i>
                    <div class="logo-shine"></div>
                    <div class="logo-pulse"></div>
                </div>
                <span class="brand-text">BrewMaster</span>
                <div class="brand-subtitle">Premium Coffee</div>
            </div>

            <!-- Navigation Links -->
            <div class="nav-links">
                <a href="dashboard" class="nav-link active" data-section="menu">
                    <div class="nav-icon">
                        <i class="fas fa-mug-hot"></i>
                    </div>
                    <span class="nav-text">Menu</span>
                    <div class="link-underline"></div>
                    <div class="link-ripple"></div>
                </a>
                <a href="mineorders" class="nav-link" data-section="orders">
                    <div class="nav-icon">
                        <i class="fas fa-receipt"></i>
                    </div>
                    <span class="nav-text">Orders</span>
                    <div class="link-underline"></div>
                    <div class="link-ripple"></div>
                </a>
                <a href="Coffeeai" class="nav-link" data-section="ai-coffee">
                    <div class="nav-icon">
                        <i class="fas fa-robot"></i>
                    </div>
                    <span class="nav-text">AI Assistant</span>
                    <div class="link-underline"></div>
                    <div class="link-ripple"></div>
                </a>
                <a href="profilelogin" class="nav-link" data-section="profile">
                    <div class="nav-icon">
                        <i class="fas fa-user-cog"></i>
                    </div>
                    <span class="nav-text">Profile</span>
                    <div class="link-underline"></div>
                    <div class="link-ripple"></div>
                </a>
            </div>

            <!-- Right Side Controls -->
            <div class="nav-controls">
                <div class="search-container">
                    <i class="fas fa-search search-icon"></i>
                    <input type="text" class="search-input" id="coffeeSearch" placeholder="Discover your perfect brew...">
                    <div class="search-wave"></div>
                    <div class="search-loader">
                        <div class="loader-dots">
                            <div class="dot"></div>
                            <div class="dot"></div>
                            <div class="dot"></div>
                        </div>
                    </div>
                    <div class="search-results" id="searchResults"></div>
                </div>
                
                <div class="control-buttons">
                    <button class="control-btn theme-toggle" id="themeToggle">
                        
                        
                    </button>
                </div>
            </div>
        </div>

        <!-- Navigation Bottom Bar -->
        <div class="nav-bottom-bar">
            <div class="nav-progress"></div>
            <div class="nav-scroll-indicator"></div>
        </div>
    </nav>

    <!-- Main Content Area -->
    <main class="main-content">
        <div class="content-container">
            <!-- Welcome Hero Section -->
            <section class="welcome-hero">
                <div class="hero-content">
                    <div class="hero-text">
                        <h1 class="welcome-title">
                            <span class="title-line">Welcome to</span>
                            <span class="title-highlight">BrewMaster</span>
                        </h1>
                        <p class="welcome-subtitle">Your Ultimate Coffee Experience Awaits</p>
                        <p class="welcome-description">Discover handcrafted coffee blends, artisanal brewing techniques, and unparalleled flavor experiences curated by our master baristas.</p>
                        
                        <div class="hero-stats">
                            <div class="stat-item">
                                <div class="stat-number">11+</div>
                                <div class="stat-label">Coffee Varieties</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">15+</div>
                                <div class="stat-label">Brewing Methods</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">98%</div>
                                <div class="stat-label">Customer Satisfaction</div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="hero-visual">
                        <div class="coffee-cup-animation">
                            <div class="coffee-cup">
                                <div class="cup-top"></div>
                                <div class="cup-body"></div>
                                <div class="cup-bottom"></div>
                                <div class="handle"></div>
                                <div class="coffee-liquid"></div>
                                <div class="coffee-foam"></div>
                                <div class="steam steam-1"></div>
                                <div class="steam steam-2"></div>
                                <div class="steam steam-3"></div>
                                <div class="coffee-beans-falling">
                                    <div class="falling-bean"></div>
                                    <div class="falling-bean"></div>
                                    <div class="falling-bean"></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="hero-scroll-indicator">
                    <div class="scroll-arrow"></div>
                    <span>Explore Our Collection</span>
                </div>
            </section>
            
            <!-- Coffee Gallery Section -->
            <section class="coffee-gallery-section" id="coffeeGallerySection">
                <div class="section-header">
                    <div class="section-badge">
                        <i class="fas fa-star"></i>
                        Premium Selection
                    </div>
                    <h2 class="section-title">Our Artisanal Coffee Collection</h2>
                    <p class="section-subtitle">Each cup tells a story of passion, precision, and perfection</p>
                </div>
                
                <div class="coffee-gallery" id="coffeeGallery">
                    <!-- Coffee Item 1 -->
                    <div class="coffee-item" data-name="Affogato" data-price="499" data-description="A delightful Italian dessert coffee with a scoop of vanilla gelato topped with a shot of hot espresso. The contrast between the cold gelato and hot espresso creates a unique sensory experience that's both refreshing and energizing.">
                        <div class="coffee-image-container">
                            <img src="staticfiles/Images/dashboard/affogato.jpeg" alt="Affogato" class="coffee-image">
                            <div class="image-overlay">
                                <div class="price-tag">₹499</div>
                                <div class="description-preview">
                                    <p>A delightful Italian dessert coffee with gelato and espresso...</p>
                                </div>
                            </div>
                        </div>
                        <div class="coffee-info">
                            <h3 class="coffee-name">Affogato</h3>
                            <p class="coffee-description">Italian dessert coffee with gelato</p>
                            <div class="coffee-details">
                                <span class="detail-tag">Dessert</span>
                                <span class="detail-tag">Italian</span>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Coffee Item 2 -->
                    <div class="coffee-item" data-name="Americano" data-price="399" data-description="A classic coffee drink made by diluting an espresso with hot water, giving it a similar strength to traditional brewed coffee but with a different flavor profile. Perfect for those who enjoy a longer, smoother coffee experience.">
                        <div class="coffee-image-container">
                            <img src="staticfiles/Images/dashboard/americano.jpg" alt="Americano" class="coffee-image">
                            <div class="image-overlay">
                                <div class="price-tag">₹399</div>
                                <div class="description-preview">
                                    <p>A classic espresso diluted with hot water for a smooth experience...</p>
                                </div>
                            </div>
                        </div>
                        <div class="coffee-info">
                            <h3 class="coffee-name">Americano</h3>
                            <p class="coffee-description">Espresso diluted with hot water</p>
                            <div class="coffee-details">
                                <span class="detail-tag">Classic</span>
                                <span class="detail-tag">Smooth</span>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Coffee Item 3 -->
                    <div class="coffee-item" data-name="Café Au Lait" data-price="449" data-description="A French coffee drink made with equal parts coffee and steamed milk, creating a smooth and creamy beverage. Traditionally made with French press coffee rather than espresso, offering a milder flavor profile.">
                        <div class="coffee-image-container">
                            <img src="staticfiles/Images/dashboard/cafeaulait.jpeg" alt="Café Au Lait" class="coffee-image">
                            <div class="image-overlay">
                                <div class="price-tag">₹449</div>
                                <div class="description-preview">
                                    <p>French-style coffee with equal parts coffee and steamed milk...</p>
                                </div>
                            </div>
                        </div>
                        <div class="coffee-info">
                            <h3 class="coffee-name">Café Au Lait</h3>
                            <p class="coffee-description">Equal parts coffee and steamed milk</p>
                            <div class="coffee-details">
                                <span class="detail-tag">French</span>
                                <span class="detail-tag">Creamy</span>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Coffee Item 4 -->
                    <div class="coffee-item" data-name="Café Cubano" data-price="499" data-description="A traditional Cuban coffee drink made by sweetening espresso with demerara sugar as it is being brewed. This creates a sweet, rich crema that distinguishes it from regular sweetened espresso.">
                        <div class="coffee-image-container">
                            <img src="staticfiles/Images/dashboard/cafecubano.png" alt="Café Cubano" class="coffee-image">
                            <div class="image-overlay">
                                <div class="price-tag">₹499</div>
                                <div class="description-preview">
                                    <p>Traditional Cuban espresso sweetened during brewing...</p>
                                </div>
                            </div>
                        </div>
                        <div class="coffee-info">
                            <h3 class="coffee-name">Café Cubano</h3>
                            <p class="coffee-description">Sweetened Cuban espresso</p>
                            <div class="coffee-details">
                                <span class="detail-tag">Cuban</span>
                                <span class="detail-tag">Sweet</span>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Coffee Item 5 -->
                    <div class="coffee-item" data-name="Cappuccino" data-price="479" data-description="An Italian coffee drink made with equal parts espresso, steamed milk, and milk foam, often topped with cinnamon or cocoa powder. The perfect balance of rich espresso and creamy texture.">
                        <div class="coffee-image-container">
                            <img src="staticfiles/Images/dashboard/Cappuccino.jpg" alt="Cappuccino" class="coffee-image">
                            <div class="image-overlay">
                                <div class="price-tag">₹479</div>
                                <div class="description-preview">
                                    <p>Classic Italian coffee with espresso, steamed milk, and foam...</p>
                                </div>
                            </div>
                        </div>
                        <div class="coffee-info">
                            <h3 class="coffee-name">Cappuccino</h3>
                            <p class="coffee-description">Espresso with steamed milk and foam</p>
                            <div class="coffee-details">
                                <span class="detail-tag">Italian</span>
                                <span class="detail-tag">Classic</span>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Coffee Item 6 -->
                    <div class="coffee-item" data-name="Cortado" data-price="429" data-description="A Spanish coffee drink made with equal parts espresso and warm milk to reduce the acidity of the espresso. Served in a small glass, it's the perfect midday pick-me-up.">
                        <div class="coffee-image-container">
                            <img src="staticfiles/Images/dashboard/cortado.png" alt="Cortado" class="coffee-image">
                            <div class="image-overlay">
                                <div class="price-tag">₹429</div>
                                <div class="description-preview">
                                    <p>Spanish coffee with equal parts espresso and warm milk...</p>
                                </div>
                            </div>
                        </div>
                        <div class="coffee-info">
                            <h3 class="coffee-name">Cortado</h3>
                            <p class="coffee-description">Equal parts espresso and warm milk</p>
                            <div class="coffee-details">
                                <span class="detail-tag">Spanish</span>
                                <span class="detail-tag">Smooth</span>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Coffee Item 7 -->
                    <div class="coffee-item" data-name="Dalgona Coffee" data-price="549" data-description="A whipped coffee drink made by whipping equal parts instant coffee, sugar, and hot water until creamy, then served over milk. Became popular during the pandemic as a fun, Instagram-worthy coffee creation.">
                        <div class="coffee-image-container">
                            <img src="staticfiles/Images/dashboard/dalgona.png" alt="Dalgona Coffee" class="coffee-image">
                            <div class="image-overlay">
                                <div class="price-tag">₹549</div>
                                <div class="description-preview">
                                    <p>Whipped coffee sensation served over cold or warm milk...</p>
                                </div>
                            </div>
                        </div>
                        <div class="coffee-info">
                            <h3 class="coffee-name">Dalgona Coffee</h3>
                            <p class="coffee-description">Whipped coffee over milk</p>
                            <div class="coffee-details">
                                <span class="detail-tag">Trending</span>
                                <span class="detail-tag">Sweet</span>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Coffee Item 8 -->
                    <div class="coffee-item" data-name="Espresso" data-price="349" data-description="A concentrated form of coffee served in small, strong shots and is the base for many coffee drinks. Made by forcing pressurized hot water through finely-ground coffee beans.">
                        <div class="coffee-image-container">
                            <img src="staticfiles/Images/dashboard/Espresso.png" alt="Espresso" class="coffee-image">
                            <div class="image-overlay">
                                <div class="price-tag">₹349</div>
                                <div class="description-preview">
                                    <p>Concentrated coffee base for all espresso-based drinks...</p>
                                </div>
                            </div>
                        </div>
                        <div class="coffee-info">
                            <h3 class="coffee-name">Espresso</h3>
                            <p class="coffee-description">Concentrated coffee base</p>
                            <div class="coffee-details">
                                <span class="detail-tag">Strong</span>
                                <span class="detail-tag">Classic</span>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Coffee Item 9 -->
                    <div class="coffee-item" data-name="Macchiato" data-price="300" data-description="An espresso coffee drink with a small amount of milk, usually foamed. The name means 'stained' or 'spotted' in Italian, referring to the way the milk 'stains' the espresso.">
                        <div class="coffee-image-container">
                            <img src="staticfiles/Images/welcomecoffee/macchiato.png" alt="Macchiato" class="coffee-image">
                            <div class="image-overlay">
                                <div class="price-tag">₹300</div>
                                <div class="description-preview">
                                    <p>Espresso 'stained' with a small amount of milk foam...</p>
                                </div>
                            </div>
                        </div>
                        <div class="coffee-info">
                            <h3 class="coffee-name">Macchiato</h3>
                            <p class="coffee-description">Espresso with a dash of milk foam</p>
                            <div class="coffee-details">
                                <span class="detail-tag">Italian</span>
                                <span class="detail-tag">Bold</span>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Coffee Item 10 -->
                    <div class="coffee-item" data-name="Chocolate Mocha" data-price="350" data-description="A delicious blend of espresso, steamed milk, and chocolate, typically topped with whipped cream. Combines the rich flavors of coffee and chocolate for an indulgent treat.">
                        <div class="coffee-image-container">
                            <img src="staticfiles/Images/welcomecoffee/mocha2.jpg" alt="Chocolate Mocha" class="coffee-image">
                            <div class="image-overlay">
                                <div class="price-tag">₹350</div>
                                <div class="description-preview">
                                    <p>Rich blend of espresso, chocolate, and steamed milk...</p>
                                </div>
                            </div>
                        </div>
                        <div class="coffee-info">
                            <h3 class="coffee-name">Chocolate Mocha</h3>
                            <p class="coffee-description">Espresso with chocolate and steamed milk</p>
                            <div class="coffee-details">
                                <span class="detail-tag">Sweet</span>
                                <span class="detail-tag">Indulgent</span>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Coffee Item 11 -->
                    <div class="coffee-item" data-name="Luna Special" data-price="330" data-description="Our signature house blend featuring a unique combination of medium-roast beans with hints of caramel and nuts. A smooth, balanced coffee perfect for any time of day.">
                        <div class="coffee-image-container">
                            <img src="staticfiles/Images/welcomecoffee/luna.jpg" alt="Luna Special" class="coffee-image">
                            <div class="image-overlay">
                                <div class="price-tag">₹330</div>
                                <div class="description-preview">
                                    <p>Signature house blend with caramel and nut notes...</p>
                                </div>
                            </div>
                        </div>
                        <div class="coffee-info">
                            <h3 class="coffee-name">Luna Special</h3>
                            <p class="coffee-description">Signature house blend with caramel notes</p>
                            <div class="coffee-details">
                                <span class="detail-tag">House Blend</span>
                                <span class="detail-tag">Balanced</span>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Coffee Item 12 -->
                    <div class="coffee-item" data-name="Starry Night" data-price="320" data-description="A special evening blend with dark chocolate undertones and a smooth finish. Perfect for those who enjoy a richer, more intense coffee experience as the day winds down.">
                        <div class="coffee-image-container">
                            <img src="staticfiles/Images/welcomecoffee/starrynight.jpeg" alt="Starry Night" class="coffee-image">
                            <div class="image-overlay">
                                <div class="price-tag">₹320</div>
                                <div class="description-preview">
                                    <p>Evening blend with dark chocolate undertones...</p>
                                </div>
                            </div>
                        </div>
                        <div class="coffee-info">
                            <h3 class="coffee-name">Starry Night</h3>
                            <p class="coffee-description">Evening blend with dark chocolate notes</p>
                            <div class="coffee-details">
                                <span class="detail-tag">Evening</span>
                                <span class="detail-tag">Rich</span>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Coffee Item 13 -->
                    <div class="coffee-item" data-name="Caramel Latte" data-price="320" data-description="A smooth and creamy latte made with rich espresso, steamed milk, and sweet caramel syrup. Topped with a drizzle of caramel sauce for an indulgent coffee experience that balances sweetness with the bold flavor of coffee.">
                        <div class="coffee-image-container">
                            <img src="staticfiles/Images/welcomecoffee/lattee.png" alt="Caramel Latte" class="coffee-image">
                            <div class="image-overlay">
                                <div class="price-tag">₹320</div>
                                <div class="description-preview">
                                    <p>Smooth latte with caramel syrup and steamed milk...</p>
                                </div>
                            </div>
                        </div>
                        <div class="coffee-info">
                            <h3 class="coffee-name">Caramel Latte</h3>
                            <p class="coffee-description">Espresso with caramel and steamed milk</p>
                            <div class="coffee-details">
                                <span class="detail-tag">Sweet</span>
                                <span class="detail-tag">Creamy</span>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </div>
    </main>

    <!-- Coffee Details Modal -->
    <div class="coffee-modal" id="coffeeModal">
        <div class="modal-backdrop"></div>
        <div class="modal-container">
            <div class="modal-content">
                <button class="close-modal" id="closeModal">
                    <i class="fas fa-times"></i>
                </button>
                
                <div class="modal-body">
                    <div class="modal-visual">
                        <div class="modal-image-container">
                            <img id="modalImage" src="" alt="Coffee" class="modal-image">
                        </div>
                    </div>
                    
                    <div class="modal-info">
                        <div class="modal-header">
                            <h2 id="modalName" class="modal-name"></h2>
                        </div>
                        
                        <div class="modal-price" id="modalPrice"></div>
                        
                        <p id="modalDescription" class="modal-description"></p>
                        
                        <div class="modal-actions">
                            <button class="btn-primary add-to-cart-btn" id="orderNowBtn">
                                <i class="fas fa-shopping-cart"></i>
                                Order Now
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Scroll to Top Button -->
    <button class="scroll-to-top" id="scrollToTop">
        <i class="fas fa-chevron-up"></i>
        <div class="scroll-progress"></div>
    </button>

    <!-- Loading Screen -->
    <div class="loading-screen" id="loadingScreen">
        <div class="loading-content">
            <div class="loading-coffee">
                <div class="loading-cup">
                    <div class="loading-liquid"></div>
                </div>
                <div class="loading-steam">
                    <div></div>
                    <div></div>
                    <div></div>
                </div>
            </div>
            <h2>BrewMaster</h2>
            <p>Preparing your coffee experience...</p>
        </div>
    </div>

    <script src="staticfiles/Js/dashboardjs.js"></script>
    
    <script>
    document.addEventListener('DOMContentLoaded', function() {
        // Coffee item click handlers
        const coffeeItems = document.querySelectorAll('.coffee-item');
        const coffeeModal = document.getElementById('coffeeModal');
        const modalName = document.getElementById('modalName');
        const modalPrice = document.getElementById('modalPrice');
        const modalDescription = document.getElementById('modalDescription');
        const modalImage = document.getElementById('modalImage');
        const orderNowBtn = document.getElementById('orderNowBtn');
        const closeModal = document.getElementById('closeModal');
        
        coffeeItems.forEach(item => {
            item.addEventListener('click', function() {
                const name = this.getAttribute('data-name');
                const price = this.getAttribute('data-price');
                const description = this.getAttribute('data-description');
                const image = this.querySelector('.coffee-image').src;
                
                // Update modal content
                modalName.textContent = name;
                modalPrice.textContent = `₹${price}`;
                modalDescription.textContent = description;
                modalImage.src = image;
                
                // Set coffee name in order button
                orderNowBtn.setAttribute('data-coffee-name', name);
                
                // Show modal
                coffeeModal.classList.add('active');
                document.body.style.overflow = 'hidden';
            });
        });
        
        // Order Now button click - FIXED THIS LINE
        orderNowBtn.addEventListener('click', function() {
            const coffeeName = this.getAttribute('data-coffee-name');
            if (coffeeName) {
                // Redirect to Spring Controller endpoint with coffee parameter
                window.location.href = 'ordertaken?coffee=' + encodeURIComponent(coffeeName);
            } else {
                window.location.href = 'ordertaken';
            }
        });
        
        // Close modal
        closeModal.addEventListener('click', function() {
            coffeeModal.classList.remove('active');
            document.body.style.overflow = 'auto';
        });
        
        // Close modal when clicking backdrop
        coffeeModal.addEventListener('click', function(e) {
            if (e.target.classList.contains('modal-backdrop')) {
                coffeeModal.classList.remove('active');
                document.body.style.overflow = 'auto';
            }
        });
    });
    </script>
</body>
</html>