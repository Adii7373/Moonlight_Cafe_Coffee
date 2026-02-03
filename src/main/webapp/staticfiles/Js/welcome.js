// DOM Content Loaded
document.addEventListener('DOMContentLoaded', function() {
    initializePage();
});

// Initialize all page functionality
function initializePage() {
    // Show loading screen initially
    showLoadingScreen();
    
    // Initialize all components after a short delay
    setTimeout(() => {
        hideLoadingScreen();
        initializeAnimations();
        setupEventListeners();
        initializeMoonlightEffects();
        showWelcomeNotification();
        initializeScrollEffects();
    }, 2000);
}

// Show loading screen
function showLoadingScreen() {
    const loadingScreen = document.getElementById('loadingScreen');
    if (loadingScreen) {
        loadingScreen.classList.remove('hidden');
    }
}

// Hide loading screen
function hideLoadingScreen() {
    const loadingScreen = document.getElementById('loadingScreen');
    if (loadingScreen) {
        loadingScreen.classList.add('hidden');
    }
}

// Initialize animations and effects
function initializeAnimations() {
    // Initialize scroll animations
    initializeScrollAnimations();
    
    // Initialize coffee card animations
    initializeCoffeeCards();
    
    // Initialize floating elements
    initializeFloatingElements();
}

// Initialize scroll animations
function initializeScrollAnimations() {
    const observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -50px 0px'
    };

    const observer = new IntersectionObserver(function(entries) {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add('visible');
                
                // Add staggered animation for coffee cards
                if (entry.target.classList.contains('coffee-card')) {
                    const delay = Array.from(document.querySelectorAll('.coffee-card')).indexOf(entry.target) * 100;
                    setTimeout(() => {
                        entry.target.style.animationDelay = '0s';
                    }, delay);
                }
            }
        });
    }, observerOptions);

    // Observe elements for scroll animations
    document.querySelectorAll('.coffee-card, .feature-card, .about-content, .address-card, .section-header').forEach(el => {
        el.classList.add('fade-in');
        observer.observe(el);
    });
}

// Initialize coffee cards with enhanced interactions
function initializeCoffeeCards() {
    const coffeeCards = document.querySelectorAll('.coffee-card');
    
    coffeeCards.forEach((card, index) => {
        // Add staggered entrance animation
        card.style.animationDelay = `${index * 0.1}s`;
        
        // Enhanced hover effects
        card.addEventListener('mouseenter', function() {
            this.style.transform = 'translateY(-15px) scale(1.02)';
            createHoverGlow(this);
            animateCardIcon(this);
        });
        
        card.addEventListener('mouseleave', function() {
            this.style.transform = 'translateY(-10px) scale(1)';
            removeHoverGlow(this);
        });
        
        // Enhanced click effects
        card.addEventListener('click', function(e) {
            const coffeeType = this.getAttribute('data-coffee');
            createRippleEffect(e, this);
            setTimeout(() => {
                openCoffeeModal(coffeeType);
            }, 400);
        });
    });
}

// Initialize moonlight-specific effects
function initializeMoonlightEffects() {
    // Animate moon glow
    animateMoonGlow();
    
    // Initialize coffee steam animation
    initializeCoffeeSteam();
    
    // Create floating coffee beans
    createFloatingBeans();
    
    // Initialize starfield animation
    initializeStarfield();
}

// Animate moon glow effect
function animateMoonGlow() {
    const moon = document.querySelector('.moon');
    if (moon) {
        setInterval(() => {
            moon.style.boxShadow = '0 0 50px rgba(248, 181, 0, 0.8)';
            setTimeout(() => {
                moon.style.boxShadow = '0 0 40px rgba(248, 181, 0, 0.6)';
            }, 1500);
        }, 4000);
    }
}

// Initialize coffee steam animation
function initializeCoffeeSteam() {
    const steamContainer = document.querySelector('.visual-steam');
    
    // Create continuous steam effect
    setInterval(() => {
        createSteamEffect(steamContainer);
    }, 2000);
}

// Create steam effect
function createSteamEffect(container) {
    for (let i = 0; i < 2; i++) {
        setTimeout(() => {
            const steam = document.createElement('div');
            steam.className = 'steam-line';
            steam.style.cssText = `
                width: 6px;
                height: 35px;
                background: rgba(255, 255, 255, 0.8);
                border-radius: 50%;
                position: absolute;
                bottom: 0;
                left: ${-20 + (i * 20)}px;
                animation: steamRise 3s ease-in-out forwards;
                filter: blur(2px);
            `;
            container.appendChild(steam);
            
            setTimeout(() => {
                steam.remove();
            }, 3000);
        }, i * 400);
    }
}

// Create floating coffee beans
function createFloatingBeans() {
    const visualContainer = document.querySelector('.moonlight-visual');
    if (!visualContainer) return;
    
    // Add additional floating beans
    for (let i = 0; i < 5; i++) {
        setTimeout(() => {
            const bean = document.createElement('div');
            bean.className = 'floating-coffee-bean';
            bean.style.cssText = `
                top: ${Math.random() * 100}%;
                left: ${Math.random() * 100}%;
                animation-delay: ${Math.random() * 5}s;
            `;
            visualContainer.appendChild(bean);
        }, i * 500);
    }
}

// Initialize starfield animation
function initializeStarfield() {
    const starsContainer = document.querySelector('.stars');
    if (!starsContainer) return;
    
    // Create additional stars dynamically
    for (let i = 0; i < 50; i++) {
        const star = document.createElement('div');
        star.style.cssText = `
            position: absolute;
            width: ${Math.random() * 3 + 1}px;
            height: ${Math.random() * 3 + 1}px;
            background: white;
            border-radius: 50%;
            top: ${Math.random() * 100}%;
            left: ${Math.random() * 100}%;
            opacity: ${Math.random() * 0.7 + 0.3};
            animation: twinkle ${Math.random() * 5 + 3}s ease-in-out infinite;
        `;
        starsContainer.appendChild(star);
    }
}

// Setup event listeners
function setupEventListeners() {
    // CTA buttons
    const exploreBtn = document.getElementById('exploreBtn');
    const aboutBtn = document.getElementById('aboutBtn');

    if (exploreBtn) {
        exploreBtn.addEventListener('click', function() {
            createButtonRipple(this);
            animateButtonIcon(this);
            setTimeout(() => {
                document.getElementById('coffeeGallery').scrollIntoView({ 
                    behavior: 'smooth',
                    block: 'start'
                });
                showNotification('Discover our premium coffee collection! 🌟');
            }, 300);
        });
    }

    if (aboutBtn) {
        aboutBtn.addEventListener('click', function() {
            createButtonRipple(this);
            animateButtonIcon(this);
            setTimeout(() => {
                document.getElementById('aboutSection').scrollIntoView({ 
                    behavior: 'smooth',
                    block: 'start'
                });
                showNotification('Learn about our celestial story! 🌙');
            }, 300);
        });
    }

    // Modal close events
    const closeModalBtn = document.querySelector('.close-modal');
    const modal = document.getElementById('coffeeModal');

    if (closeModalBtn) {
        closeModalBtn.addEventListener('click', closeModal);
    }

    if (modal) {
        modal.addEventListener('click', function(e) {
            if (e.target === this) closeModal();
        });
    }

    // Order button in modal
    const orderBtn = document.querySelector('.modal-order-btn');
    if (orderBtn) {
        orderBtn.addEventListener('click', function() {
            createButtonRipple(this);
            showNotification('Added to your order! 🛒');
            setTimeout(closeModal, 1000);
        });
    }

    // Address action buttons
    const directionBtn = document.querySelector('.address-actions .btn-outline:nth-child(1)');
    const callBtn = document.querySelector('.address-actions .btn-outline:nth-child(2)');

    if (directionBtn) {
        directionBtn.addEventListener('click', function() {
            createButtonRipple(this);
            showNotification('Opening maps with directions to Moonlight Cafe! 🗺️');
        });
    }

    if (callBtn) {
        callBtn.addEventListener('click', function() {
            createButtonRipple(this);
            showNotification('Calling Moonlight Cafe... 📞');
        });
    }

    // Keyboard events
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') closeModal();
    });

    // Window resize handling
    window.addEventListener('resize', debounce(handleResize, 250));
    
    // Initialize scroll to top button
    initializeScrollToTop();
}

// Initialize scroll to top functionality
function initializeScrollToTop() {
    const scrollBtn = document.getElementById('scrollToTop');
    
    window.addEventListener('scroll', function() {
        if (window.pageYOffset > 300) {
            scrollBtn.classList.add('visible');
        } else {
            scrollBtn.classList.remove('visible');
        }
    });
    
    scrollBtn.addEventListener('click', function() {
        window.scrollTo({
            top: 0,
            behavior: 'smooth'
        });
    });
}

// Initialize scroll effects
function initializeScrollEffects() {
    // Add parallax effect to background
    window.addEventListener('scroll', function() {
        const scrolled = window.pageYOffset;
        const stars = document.querySelector('.stars');
        const twinkling = document.querySelector('.twinkling');
        
        if (stars) {
            stars.style.transform = `translateY(${scrolled * 0.5}px)`;
        }
        
        if (twinkling) {
            twinkling.style.transform = `translateY(${scrolled * 0.3}px)`;
        }
    });
}

// Open coffee modal with details
function openCoffeeModal(coffeeType) {
    const modal = document.getElementById('coffeeModal');
    const modalImg = document.getElementById('modalImg');
    const modalTitle = document.getElementById('modalTitle');
    const modalDescription = document.getElementById('modalDescription');
    const modalPrice = document.getElementById('modalPrice');
    
    const coffeeData = {
        espresso: {
            img: 'staticfiles/Images/welcomecoffee/esperso.jpg',
            title: 'Espresso',
            description: 'A rich, bold coffee shot that forms the foundation of all our coffee creations. Perfect for those who appreciate the pure essence of coffee. Made from our finest Arabica beans, roasted to perfection. Each shot is carefully extracted to deliver the perfect balance of flavor and aroma.',
            price: '₹180'
        },
        latte: {
            img: 'staticfiles/Images/welcomecoffee/lattee.png',
            title: 'Caramel Latte',
            description: 'Smooth espresso combined with steamed milk, velvety foam, and a drizzle of golden caramel. A classic choice for coffee lovers seeking comfort in a cup. Our signature caramel sauce adds a sweet, buttery flavor that perfectly complements the rich espresso.',
            price: '₹220'
        },
        macchiato: {
            img: 'staticfiles/Images/welcomecoffee/macchiato.png',
            title: 'Caramel Macchiato',
            description: 'Layered espresso with vanilla syrup, perfectly steamed milk, delicate foam, and artistic caramel drizzle. A sweet and sophisticated treat that delights the senses. Each layer tells a story of careful craftsmanship and attention to detail.',
            price: '₹200'
        },
        mocha: {
            img: 'staticfiles/Images/welcomecoffee/mocha2.jpg',
            title: 'Chocolate Mocha',
            description: 'The perfect blend of rich espresso, premium dark chocolate, and steamed milk. A chocolate lover\'s dream come true, topped with whipped cream and cocoa. We use only the finest Belgian chocolate for an indulgent experience.',
            price: '₹240'
        },
        luna: {
            img: 'staticfiles/Images/welcomecoffee/luna.jpg',
            title: 'Luna Special',
            description: 'Our signature blend crafted under the moonlight. A unique combination of exotic spices, premium coffee beans, and a touch of celestial magic that transports you to another world. This exclusive blend is available only at Moonlight Cafe.',
            price: '₹280'
        },
        starrynight: {
            img: 'staticfiles/Images/welcomecoffee/starrynight.jpeg',
            title: 'Starry Night Blend',
            description: 'Inspired by the night sky, this exquisite blend features notes of dark chocolate, caramel, and a hint of vanilla. A celestial experience in every sip. The perfect companion for late-night conversations and quiet moments.',
            price: '₹260'
        }
    };
    
    const data = coffeeData[coffeeType];
    if (data && modal && modalImg && modalTitle && modalDescription && modalPrice) {
        // Preload image for smooth transition
        const preloadImg = new Image();
        preloadImg.src = data.img;
        preloadImg.onload = function() {
            modalImg.src = data.img;
            modalTitle.textContent = data.title;
            modalDescription.textContent = data.description;
            modalPrice.textContent = data.price;
            
            // Show modal with animation
            modal.style.display = 'block';
            document.body.style.overflow = 'hidden';
            
            // Add entrance animation to modal content
            const modalContent = modal.querySelector('.modal-content');
            modalContent.style.animation = 'modalSlideIn 0.4s ease-out';
            
            showNotification(`Discovering ${data.title} ✨`);
        };
    }
}

// Close modal with animation
function closeModal() {
    const modal = document.getElementById('coffeeModal');
    if (modal) {
        const modalContent = modal.querySelector('.modal-content');
        
        modalContent.style.animation = 'modalSlideIn 0.3s ease-out reverse';
        
        setTimeout(() => {
            modal.style.display = 'none';
            document.body.style.overflow = 'auto';
            if (modalContent) {
                modalContent.style.animation = '';
            }
        }, 300);
    }
}

// Show notification
function showNotification(message) {
    const notification = document.getElementById('notification');
    const notificationText = document.getElementById('notificationText');
    
    if (notification && notificationText) {
        notificationText.textContent = message;
        notification.classList.add('show');
        
        // Add entrance animation
        notification.style.animation = 'slideInRight 0.4s ease-out';
        
        setTimeout(() => {
            notification.classList.remove('show');
            notification.style.animation = '';
        }, 4000);
    }
}

// Welcome notification
function showWelcomeNotification() {
    setTimeout(() => {
        showNotification('Welcome to Moonlight Coffee! Experience the magic ☕🌙');
    }, 1500);
}

// Create ripple effect on click
function createRippleEffect(event, element) {
    const ripple = document.createElement('div');
    const rect = element.getBoundingClientRect();
    const size = Math.max(rect.width, rect.height);
    const x = event.clientX - rect.left - size / 2;
    const y = event.clientY - rect.top - size / 2;
    
    ripple.style.cssText = `
        position: absolute;
        width: ${size}px;
        height: ${size}px;
        background: rgba(248, 181, 0, 0.6);
        border-radius: 50%;
        transform: scale(0);
        animation: ripple 0.6s linear;
        pointer-events: none;
        top: ${y}px;
        left: ${x}px;
        z-index: 1;
    `;
    
    element.style.position = 'relative';
    element.style.overflow = 'hidden';
    element.appendChild(ripple);
    
    setTimeout(() => {
        ripple.remove();
    }, 600);
}

// Create button ripple effect
function createButtonRipple(button) {
    const ripple = document.createElement('span');
    const rect = button.getBoundingClientRect();
    const size = Math.max(rect.width, rect.height);
    
    ripple.style.cssText = `
        position: absolute;
        border-radius: 50%;
        background: rgba(255, 255, 255, 0.6);
        transform: scale(0);
        animation: ripple 0.6s linear;
        pointer-events: none;
        top: 50%;
        left: 50%;
        width: ${size}px;
        height: ${size}px;
        margin-top: -${size/2}px;
        margin-left: -${size/2}px;
    `;
    
    button.style.position = 'relative';
    button.style.overflow = 'hidden';
    button.appendChild(ripple);
    
    setTimeout(() => {
        ripple.remove();
    }, 600);
}

// Create hover glow effect
function createHoverGlow(card) {
    card.style.boxShadow = `
        0 25px 50px rgba(248, 181, 0, 0.3),
        0 0 80px rgba(248, 181, 0, 0.1),
        inset 0 0 30px rgba(248, 181, 0, 0.1)
    `;
}

// Remove hover glow
function removeHoverGlow(card) {
    card.style.boxShadow = '0 25px 50px rgba(248, 181, 0, 0.3)';
}

// Animate card icon
function animateCardIcon(card) {
    const icon = card.querySelector('i');
    if (icon) {
        icon.style.transform = 'scale(1.2)';
        setTimeout(() => {
            icon.style.transform = 'scale(1)';
        }, 300);
    }
}

// Animate button icons
function animateButtonIcon(button) {
    const icon = button.querySelector('i');
    if (icon) {
        icon.style.transform = 'translateX(5px)';
        setTimeout(() => {
            icon.style.transform = 'translateX(0)';
        }, 300);
    }
}

// Initialize floating elements
function initializeFloatingElements() {
    const floatingElements = document.querySelectorAll('.floating-element');
    
    floatingElements.forEach((element, index) => {
        // Add random animation delays
        element.style.animationDelay = `${index * 0.5}s`;
        
        // Add hover effect
        element.addEventListener('mouseenter', function() {
            this.style.transform = 'scale(1.2)';
            this.style.color = '#ff6b6b';
        });
        
        element.addEventListener('mouseleave', function() {
            this.style.transform = 'scale(1)';
            this.style.color = '#f8b500';
        });
    });
}

// Handle window resize
function handleResize() {
    // Reinitialize any layout-dependent animations
    const cards = document.querySelectorAll('.coffee-card');
    cards.forEach(card => {
        card.style.transform = '';
    });
}

// Debounce function for performance
function debounce(func, wait) {
    let timeout;
    return function executedFunction(...args) {
        const later = () => {
            clearTimeout(timeout);
            func(...args);
        };
        clearTimeout(timeout);
        timeout = setTimeout(later, wait);
    };
}

// Add CSS for additional animations
const additionalStyles = document.createElement('style');
additionalStyles.textContent = `
    @keyframes ripple {
        to {
            transform: scale(4);
            opacity: 0;
        }
    }
    
    .coffee-card.animated-entrance {
        animation: fadeInUp 0.6s ease-out forwards;
    }
    
    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(30px) scale(0.9);
        }
        to {
            opacity: 1;
            transform: translateY(0) scale(1);
        }
    }
    
    .address-item {
        transition: all 0.3s ease;
    }
    
    @keyframes twinkle {
        0%, 100% {
            opacity: 0.3;
            transform: scale(1);
        }
        50% {
            opacity: 1;
            transform: scale(1.1);
        }
    }
`;
document.head.appendChild(additionalStyles);

// Initialize when page is fully loaded
window.addEventListener('load', function() {
    document.body.classList.add('page-loaded');
});

// Export functions for global access
window.moonlightApp = {
    openCoffeeModal,
    closeModal,
    showNotification,
    createRippleEffect,
    initializeMoonlightEffects
};

// Performance optimization: Preload critical images
function preloadCriticalImages() {
    const criticalImages = [
        'staticfiles/Images/welcomecoffee/esperso.jpg',
        'staticfiles/Images/welcomecoffee/lattee.png',
        'staticfiles/Images/welcomecoffee/macchiato.png'
    ];
    
    criticalImages.forEach(src => {
        const img = new Image();
        img.src = src;
    });
}

// Initialize image preloading
preloadCriticalImages();