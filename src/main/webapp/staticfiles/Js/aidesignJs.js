// Moonlight Cafe AI Assistant JavaScript
document.addEventListener('DOMContentLoaded', function() {
    // Initialize the moonlight cafe experience
    initMoonlightCafe();
    
    // Add 3D animations and effects
    add3DAnimations();
    
    // Add form validation and enhancements
    enhanceForm();
    
    // Add suggestion chip functionality
    setupSuggestionChips();
    
    // Initialize coffee animations
    initCoffeeAnimations();
    
    // Add moonlight effects
    addMoonlightEffects();
});

function initMoonlightCafe() {
    // Auto-scroll to bottom of chat
    scrollToBottom();
    
    // Add welcome effects
    addWelcomeEffects();
    
    // Initialize parallax effects
    initParallax();
}

function addWelcomeEffects() {
    // Add subtle animation to welcome message
    const welcomeMessage = document.querySelector('.ai-message');
    if (welcomeMessage) {
        welcomeMessage.style.animation = 'messageSlide 0.8s cubic-bezier(0.175, 0.885, 0.32, 1.275)';
        
        // Add moonlight glow effect
        setTimeout(() => {
            const messageGlow = welcomeMessage.querySelector('.message-glow');
            if (messageGlow) {
                messageGlow.style.opacity = '1';
                setTimeout(() => {
                    messageGlow.style.opacity = '0';
                }, 2000);
            }
        }, 500);
    }
}

function scrollToBottom() {
    const chatMessages = document.getElementById('chatMessages');
    if (chatMessages) {
        chatMessages.scrollTop = chatMessages.scrollHeight;
    }
}

function initParallax() {
    // Add subtle parallax effect to background
    window.addEventListener('scroll', function() {
        const scrolled = window.pageYOffset;
        const background = document.querySelector('.moonlight-background');
        const steam = document.querySelector('.coffee-steam-animation');
        
        if (background) {
            background.style.transform = `translateY(${scrolled * 0.3}px)`;
        }
        
        if (steam) {
            steam.style.transform = `translateY(${scrolled * 0.2}px)`;
        }
    });
}

function addMoonlightEffects() {
    // Add interactive moonlight effects
    const container = document.querySelector('.moonlight-container');
    
    container.addEventListener('mousemove', function(e) {
        const x = e.clientX / window.innerWidth;
        const y = e.clientY / window.innerHeight;
        
        // Move moonlight glow with mouse
        const moonlightGlow = document.querySelector('.moonlight-glow');
        if (moonlightGlow) {
            moonlightGlow.style.background = `
                radial-gradient(ellipse at ${x * 100}% ${y * 100}%, rgba(255, 248, 240, 0.1) 0%, transparent 50%),
                radial-gradient(ellipse at ${100 - x * 100}% ${100 - y * 100}%, rgba(139, 69, 19, 0.08) 0%, transparent 45%)
            `;
        }
        
        // Add subtle tilt to coffee cards
        const coffeeCards = document.querySelectorAll('.coffee-card');
        coffeeCards.forEach(function(card) {
            const rect = card.getBoundingClientRect();
            const cardX = (e.clientX - rect.left) / rect.width;
            const cardY = (e.clientY - rect.top) / rect.height;
            
            const tiltX = (cardY - 0.5) * 10;
            const tiltY = (0.5 - cardX) * 10;
            
            card.style.transform = `perspective(1000px) rotateX(${tiltX}deg) rotateY(${tiltY}deg) translateZ(10px)`;
        });
    });
    
    container.addEventListener('mouseleave', function() {
        // Reset coffee cards
        const coffeeCards = document.querySelectorAll('.coffee-card');
        coffeeCards.forEach(function(card) {
            card.style.transform = 'perspective(1000px) rotateX(0) rotateY(0) translateZ(0)';
        });
    });
}

function add3DAnimations() {
    // Animate coffee cards with 3D effects
    const coffeeCards = document.querySelectorAll('.coffee-card');
    coffeeCards.forEach(function(card, index) {
        card.style.animationDelay = (index * 0.1) + 's';
        
        // Add moonlight sparkle on hover
        card.addEventListener('mouseenter', function() {
            const sparkle = document.createElement('div');
            sparkle.className = 'moonlight-sparkle-hover';
            sparkle.style.cssText = `
                position: absolute;
                width: 20px;
                height: 20px;
                background: radial-gradient(circle, rgba(255,255,255,0.8) 0%, transparent 70%);
                border-radius: 50%;
                top: ${Math.random() * 100}%;
                left: ${Math.random() * 100}%;
                animation: sparklePop 0.6s ease-out forwards;
                pointer-events: none;
                z-index: 5;
            `;
            this.appendChild(sparkle);
            
            setTimeout(() => {
                if (sparkle.parentNode) {
                    sparkle.parentNode.removeChild(sparkle);
                }
            }, 600);
        });
    });
    
    // Add floating animation to main 3D assistant
    const assistant3D = document.querySelector('.ai-assistant-3d');
    if (assistant3D) {
        assistant3D.addEventListener('mouseenter', function() {
            this.style.animation = 'float3D 4s ease-in-out infinite, assistantHover 3s ease-in-out infinite';
            
            // Add extra sparkles on hover
            const sparkles = this.querySelectorAll('.sparkle');
            sparkles.forEach(sparkle => {
                sparkle.style.animation = 'sparkleTwinkle 1s ease-in-out infinite';
            });
        });
        
        assistant3D.addEventListener('mouseleave', function() {
            this.style.animation = 'float3D 8s ease-in-out infinite';
            
            // Reset sparkles
            const sparkles = this.querySelectorAll('.sparkle');
            sparkles.forEach(sparkle => {
                sparkle.style.animation = 'sparkleTwinkle 3s ease-in-out infinite';
            });
        });
    }
}

function initCoffeeAnimations() {
    // Add coffee aroma effects
    const coffeeAromas = document.querySelectorAll('.coffee-aroma');
    coffeeAromas.forEach((aroma, index) => {
        aroma.style.animationDelay = (index * 0.5) + 's';
    });
    
    // Add interactive coffee cup animations
    const coffeeCups = document.querySelectorAll('.coffee-cup-small');
    coffeeCups.forEach((cup, index) => {
        cup.addEventListener('mouseenter', function() {
            this.style.animation = 'cupSway 3s ease-in-out infinite, cupHover 0.6s ease-out forwards';
            
            // Add liquid slosh effect
            const liquid = this.querySelector('.cup-liquid');
            if (liquid) {
                liquid.style.animation = 'liquidSlosh 2s ease-in-out infinite';
            }
        });
        
        cup.addEventListener('mouseleave', function() {
            this.style.animation = 'cupSway 6s ease-in-out infinite';
            
            // Reset liquid
            const liquid = this.querySelector('.cup-liquid');
            if (liquid) {
                liquid.style.animation = '';
            }
        });
    });
}

function enhanceForm() {
    const chatForm = document.getElementById('chatForm');
    const userInput = document.querySelector('input[name="userMessage"]');
    const priceInput = document.querySelector('input[name="maxPrice"]');
    
    if (chatForm) {
        chatForm.addEventListener('submit', function(e) {
            // Validate form
            if (!userInput || !userInput.value.trim()) {
                e.preventDefault();
                if (userInput) {
                    showInputError(userInput, 'Please share your coffee thoughts with me');
                }
                return;
            }
            
            // Add moonlight brewing animation
            const sendButton = this.querySelector('.send-button');
            if (sendButton) {
                const originalText = sendButton.innerHTML;
                
                sendButton.innerHTML = '<i class="fas fa-moon"></i><span>Brewing Moonlight Magic...</span>';
                sendButton.disabled = true;
                
                // Add brewing animation
                sendButton.style.background = 'linear-gradient(135deg, #5D4037, #3E2723)';
                sendButton.style.animation = 'moonlightBrewing 1.5s ease-in-out infinite';
                
                // Add sparkling effect
                for (let i = 0; i < 5; i++) {
                    createBrewingSparkle(sendButton);
                }
                
                // Reset button after 5 seconds (fallback)
                setTimeout(function() {
                    sendButton.innerHTML = originalText;
                    sendButton.disabled = false;
                    sendButton.style.animation = '';
                    sendButton.style.background = 'linear-gradient(135deg, #8B4513, #6F4E37)';
                }, 5000);
            }
        });
    }
    
    // Enhanced input interactions
    if (userInput) {
        userInput.addEventListener('focus', function() {
            this.parentElement.style.transform = 'translateY(-3px) scale(1.02)';
            this.parentElement.style.boxShadow = '0 10px 30px rgba(139, 69, 19, 0.2)';
            clearInputError(this);
            
            // Add moonlight focus effect
            const glow = this.parentElement.querySelector('.input-glow');
            if (glow) {
                glow.style.opacity = '1';
            }
        });
        
        userInput.addEventListener('blur', function() {
            this.parentElement.style.transform = 'translateY(0) scale(1)';
            this.parentElement.style.boxShadow = '';
            
            const glow = this.parentElement.querySelector('.input-glow');
            if (glow) {
                glow.style.opacity = '0';
            }
        });
        
        // Real-time validation with moonlight theme
        userInput.addEventListener('input', function() {
            if (this.value.trim().length > 0) {
                clearInputError(this);
                this.style.background = 'linear-gradient(135deg, rgba(42, 26, 18, 0.9), rgba(62, 39, 35, 1))';
                
                // Add typing sparkle occasionally
                if (Math.random() > 0.9) {
                    createTypingSparkle(this);
                }
            } else {
                this.style.background = 'linear-gradient(135deg, rgba(42, 26, 18, 0.8), rgba(62, 39, 35, 0.9))';
            }
        });
    }
    
    // Enhanced price input
    if (priceInput) {
        priceInput.addEventListener('input', function() {
            let value = parseFloat(this.value) || 0;
            if (value < 0) {
                value = 0;
            }
            this.value = Math.floor(value);
            
            // Visual feedback for budget
            if (value > 0) {
                this.style.background = 'linear-gradient(135deg, rgba(42, 26, 18, 0.9), rgba(62, 39, 35, 1))';
                this.style.borderColor = 'rgba(139, 69, 19, 0.7)';
                
                // Add rupee sparkle
                createRupeeSparkle(this);
            } else {
                this.style.background = 'linear-gradient(135deg, rgba(42, 26, 18, 0.8), rgba(62, 39, 35, 0.9))';
                this.style.borderColor = 'rgba(139, 69, 19, 0.4)';
            }
        });
        
        priceInput.addEventListener('focus', function() {
            this.parentElement.style.transform = 'translateY(-3px) scale(1.02)';
            this.parentElement.style.boxShadow = '0 10px 30px rgba(139, 69, 19, 0.2)';
            
            const glow = this.parentElement.querySelector('.input-glow');
            if (glow) {
                glow.style.opacity = '1';
            }
        });
        
        priceInput.addEventListener('blur', function() {
            this.parentElement.style.transform = 'translateY(0) scale(1)';
            this.parentElement.style.boxShadow = '';
            
            const glow = this.parentElement.querySelector('.input-glow');
            if (glow) {
                glow.style.opacity = '0';
            }
        });
    }
}

function setupSuggestionChips() {
    const suggestionChips = document.querySelectorAll('.suggestion-chip');
    const userInput = document.querySelector('input[name="userMessage"]');
    
    suggestionChips.forEach(function(chip) {
        chip.addEventListener('click', function() {
            const question = this.getAttribute('data-question');
            if (userInput && question) {
                userInput.value = question;
                userInput.focus();
                
                // Enhanced visual feedback with moonlight theme
                this.style.background = 'linear-gradient(135deg, rgba(139, 69, 19, 0.8), rgba(107, 53, 16, 0.7))';
                this.style.color = 'white';
                this.style.transform = 'translateY(-4px) scale(1.08)';
                this.style.boxShadow = '0 12px 35px rgba(139, 69, 19, 0.5)';
                
                // Add coffee bean animation
                createCoffeeBeanAnimation(this);
                
                // Add moonlight sparkle
                createChipSparkle(this);
                
                // Reset other chips
                suggestionChips.forEach(function(otherChip) {
                    if (otherChip !== this) {
                        otherChip.style.background = 'linear-gradient(135deg, rgba(93, 64, 55, 0.6), rgba(78, 52, 46, 0.7))';
                        otherChip.style.color = '#F5F5F5';
                        otherChip.style.transform = 'translateY(0) scale(1)';
                        otherChip.style.boxShadow = '0 2px 8px rgba(139, 69, 19, 0.1)';
                    }
                }.bind(this));
                
                // Auto-submit after a short delay
                setTimeout(() => {
                    const chatForm = document.getElementById('chatForm');
                    if (chatForm) {
                        chatForm.dispatchEvent(new Event('submit'));
                    }
                }, 800);
            }
        });
    });
}

function showInputError(inputElement, message) {
    // Remove existing error
    clearInputError(inputElement);
    
    // Add error styling with moonlight theme
    inputElement.style.borderColor = 'rgba(211, 47, 47, 0.6)';
    inputElement.style.background = 'linear-gradient(135deg, rgba(66, 26, 26, 0.8), rgba(94, 39, 39, 0.9))';
    inputElement.style.boxShadow = '0 0 0 3px rgba(211, 47, 47, 0.1)';
    
    // Create error message
    const errorDiv = document.createElement('div');
    errorDiv.className = 'input-error';
    errorDiv.style.cssText = `
        color: #ef9a9a;
        font-size: 0.8rem;
        margin-top: 8px;
        margin-left: 5px;
        animation: messageSlide 0.3s ease-out;
        font-weight: 500;
    `;
    errorDiv.textContent = message;
    
    inputElement.parentElement.appendChild(errorDiv);
    
    // Enhanced shake animation with moonlight theme
    inputElement.style.animation = 'moonlightShake 0.5s ease-in-out';
    setTimeout(function() {
        inputElement.style.animation = '';
    }, 500);
    
    // Add error sparkle
    createErrorSparkle(inputElement);
}

function clearInputError(inputElement) {
    inputElement.style.borderColor = 'rgba(139, 69, 19, 0.4)';
    inputElement.style.background = 'linear-gradient(135deg, rgba(42, 26, 18, 0.8), rgba(62, 39, 35, 0.9))';
    inputElement.style.boxShadow = 'inset 0 2px 10px rgba(0, 0, 0, 0.2)';
    
    const errorDiv = inputElement.parentElement.querySelector('.input-error');
    if (errorDiv) {
        errorDiv.remove();
    }
}

// Particle Effects
function createBrewingSparkle(button) {
    const sparkle = document.createElement('div');
    sparkle.style.cssText = `
        position: absolute;
        width: 6px;
        height: 6px;
        background: radial-gradient(circle, rgba(255,255,255,0.9) 0%, transparent 70%);
        border-radius: 50%;
        top: ${Math.random() * 100}%;
        left: ${Math.random() * 100}%;
        animation: brewingSparkle 1.5s ease-out forwards;
        pointer-events: none;
        z-index: 10;
    `;
    button.appendChild(sparkle);
    
    setTimeout(() => {
        if (sparkle.parentNode) {
            sparkle.parentNode.removeChild(sparkle);
        }
    }, 1500);
}

function createTypingSparkle(input) {
    const sparkle = document.createElement('div');
    sparkle.style.cssText = `
        position: absolute;
        width: 4px;
        height: 4px;
        background: white;
        border-radius: 50%;
        top: ${10 + Math.random() * 30}px;
        right: 20px;
        animation: typingSparkle 0.8s ease-out forwards;
        pointer-events: none;
        z-index: 5;
    `;
    input.parentElement.appendChild(sparkle);
    
    setTimeout(() => {
        if (sparkle.parentNode) {
            sparkle.parentNode.removeChild(sparkle);
        }
    }, 800);
}

function createRupeeSparkle(input) {
    const sparkle = document.createElement('div');
    sparkle.style.cssText = `
        position: absolute;
        width: 8px;
        height: 8px;
        background: radial-gradient(circle, gold 0%, transparent 70%);
        border-radius: 50%;
        top: 50%;
        right: 20px;
        transform: translateY(-50%);
        animation: rupeeSparkle 0.6s ease-out forwards;
        pointer-events: none;
        z-index: 5;
    `;
    input.parentElement.appendChild(sparkle);
    
    setTimeout(() => {
        if (sparkle.parentNode) {
            sparkle.parentNode.removeChild(sparkle);
        }
    }, 600);
}

function createCoffeeBeanAnimation(chip) {
    for (let i = 0; i < 3; i++) {
        const bean = document.createElement('div');
        bean.style.cssText = `
            position: absolute;
            width: 8px;
            height: 4px;
            background: #5D4037;
            border-radius: 50%;
            top: ${Math.random() * 100}%;
            left: ${Math.random() * 100}%;
            animation: coffeeBeanFloat 0.8s ease-out forwards;
            pointer-events: none;
            z-index: 5;
        `;
        chip.appendChild(bean);
        
        setTimeout(() => {
            if (bean.parentNode) {
                bean.parentNode.removeChild(bean);
            }
        }, 800);
    }
}

function createChipSparkle(chip) {
    const sparkle = document.createElement('div');
    sparkle.style.cssText = `
        position: absolute;
        width: 15px;
        height: 15px;
        background: radial-gradient(circle, rgba(255,255,255,0.9) 0%, transparent 70%);
        border-radius: 50%;
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%);
        animation: chipSparkle 0.6s ease-out forwards;
        pointer-events: none;
        z-index: 4;
    `;
    chip.appendChild(sparkle);
    
    setTimeout(() => {
        if (sparkle.parentNode) {
            sparkle.parentNode.removeChild(sparkle);
        }
    }, 600);
}

function createErrorSparkle(input) {
    const sparkle = document.createElement('div');
    sparkle.style.cssText = `
        position: absolute;
        width: 6px;
        height: 6px;
        background: radial-gradient(circle, rgba(239, 154, 154, 0.8) 0%, transparent 70%);
        border-radius: 50%;
        top: 50%;
        right: 15px;
        transform: translateY(-50%);
        animation: errorSparkle 0.5s ease-out forwards;
        pointer-events: none;
        z-index: 5;
    `;
    input.parentElement.appendChild(sparkle);
    
    setTimeout(() => {
        if (sparkle.parentNode) {
            sparkle.parentNode.removeChild(sparkle);
        }
    }, 500);
}

// Enhanced message addition with moonlight theme
function addMessage(content, isUser) {
    if (typeof isUser === 'undefined') {
        isUser = false;
    }
    
    const chatMessages = document.getElementById('chatMessages');
    if (!chatMessages) return;
    
    const messageDiv = document.createElement('div');
    messageDiv.className = isUser ? 'message user-message' : 'message ai-message';
    messageDiv.style.animation = 'messageSlide 0.6s cubic-bezier(0.175, 0.885, 0.32, 1.275)';
    
    const avatarDiv = document.createElement('div');
    avatarDiv.className = 'message-avatar';
    avatarDiv.innerHTML = isUser ? 
        '<div class="barista-avatar"><i class="fas fa-user"></i></div>' : 
        '<div class="barista-avatar"><i class="fas fa-robot"></i><div class="avatar-sparkle"></div></div>';
    
    const contentDiv = document.createElement('div');
    contentDiv.className = 'message-content';
    
    const messageText = document.createElement('p');
    messageText.textContent = content;
    
    const timeDiv = document.createElement('div');
    timeDiv.className = 'message-time';
    timeDiv.textContent = 'Just now';
    
    const messageGlow = document.createElement('div');
    messageGlow.className = 'message-glow';
    
    contentDiv.appendChild(messageText);
    contentDiv.appendChild(timeDiv);
    
    messageDiv.appendChild(avatarDiv);
    messageDiv.appendChild(contentDiv);
    messageDiv.appendChild(messageGlow);
    
    chatMessages.appendChild(messageDiv);
    scrollToBottom();
    
    // Add moonlight glow effect for AI messages
    if (!isUser) {
        setTimeout(() => {
            messageGlow.style.opacity = '1';
            setTimeout(() => {
                messageGlow.style.opacity = '0';
            }, 2000);
        }, 300);
        
        // Add coffee aroma sparkles
        for (let i = 0; i < 3; i++) {
            setTimeout(() => {
                createAromaSparkle(messageDiv);
            }, i * 200);
        }
    }
}

// Enhanced typing indicator
function showTypingIndicator() {
    const chatMessages = document.getElementById('chatMessages');
    if (!chatMessages) return;
    
    const typingDiv = document.createElement('div');
    typingDiv.className = 'message ai-message typing-indicator';
    typingDiv.id = 'typingIndicator';
    typingDiv.style.animation = 'messageSlide 0.5s ease-out';
    
    const avatarDiv = document.createElement('div');
    avatarDiv.className = 'message-avatar';
    avatarDiv.innerHTML = '<div class="barista-avatar"><i class="fas fa-robot"></i><div class="avatar-sparkle"></div></div>';
    
    const contentDiv = document.createElement('div');
    contentDiv.className = 'message-content';
    contentDiv.innerHTML = `
        <div class="moonlight-brewing-indicator">
            <div class="moonlight-coffee-cup">
                <div class="moonlight-liquid"></div>
                <div class="moonlight-foam"></div>
                <div class="moonlight-steam"></div>
            </div>
            <span>Brewing under moonlight...</span>
        </div>
    `;
    
    typingDiv.appendChild(avatarDiv);
    typingDiv.appendChild(contentDiv);
    
    chatMessages.appendChild(typingDiv);
    scrollToBottom();
}

function hideTypingIndicator() {
    const typingIndicator = document.getElementById('typingIndicator');
    if (typingIndicator) {
        typingIndicator.style.animation = 'messageSlide 0.4s ease-out reverse forwards';
        setTimeout(() => {
            if (typingIndicator.parentNode) {
                typingIndicator.parentNode.removeChild(typingIndicator);
            }
        }, 400);
    }
}

function createAromaSparkle(messageDiv) {
    const sparkle = document.createElement('div');
    sparkle.style.cssText = `
        position: absolute;
        width: 4px;
        height: 4px;
        background: radial-gradient(circle, rgba(139, 69, 19, 0.6) 0%, transparent 70%);
        border-radius: 50%;
        top: ${Math.random() * 100}%;
        left: ${Math.random() * 100}%;
        animation: aromaSparkle 1.5s ease-out forwards;
        pointer-events: none;
        z-index: 5;
    `;
    messageDiv.appendChild(sparkle);
    
    setTimeout(() => {
        if (sparkle.parentNode) {
            sparkle.parentNode.removeChild(sparkle);
        }
    }, 1500);
}

// Additional CSS animations
const additionalStyles = `
@keyframes moonlightShake {
    0%, 100% { transform: translateX(0); }
    25% { transform: translateX(-4px); }
    75% { transform: translateX(4px); }
}

@keyframes moonlightBrewing {
    0%, 100% { 
        background: linear-gradient(135deg, #5D4037, #3E2723);
        transform: scale(1);
    }
    50% { 
        background: linear-gradient(135deg, #6F4E37, #4a2f2a);
        transform: scale(0.98);
    }
}

@keyframes brewingSparkle {
    0% {
        transform: scale(0) rotate(0deg);
        opacity: 1;
    }
    50% {
        transform: scale(1.5) rotate(180deg);
        opacity: 0.7;
    }
    100% {
        transform: scale(2) rotate(360deg);
        opacity: 0;
    }
}

@keyframes typingSparkle {
    0% {
        transform: translateY(0) scale(0);
        opacity: 0;
    }
    50% {
        transform: translateY(-10px) scale(1);
        opacity: 1;
    }
    100% {
        transform: translateY(-20px) scale(0);
        opacity: 0;
    }
}

@keyframes rupeeSparkle {
    0% {
        transform: translateY(-50%) scale(0) rotate(0deg);
        opacity: 0;
    }
    50% {
        transform: translateY(-50%) scale(1.2) rotate(180deg);
        opacity: 1;
    }
    100% {
        transform: translateY(-50%) scale(0) rotate(360deg);
        opacity: 0;
    }
}

@keyframes coffeeBeanFloat {
    0% {
        transform: translateY(0) rotate(0deg) scale(1);
        opacity: 1;
    }
    50% {
        transform: translateY(-25px) rotate(180deg) scale(1.2);
        opacity: 0.8;
    }
    100% {
        transform: translateY(-50px) rotate(360deg) scale(0);
        opacity: 0;
    }
}

@keyframes chipSparkle {
    0% {
        transform: translate(-50%, -50%) scale(0);
        opacity: 0;
    }
    50% {
        transform: translate(-50%, -50%) scale(1.5);
        opacity: 1;
    }
    100% {
        transform: translate(-50%, -50%) scale(2);
        opacity: 0;
    }
}

@keyframes errorSparkle {
    0% {
        transform: translateY(-50%) scale(0);
        opacity: 0;
    }
    50% {
        transform: translateY(-50%) scale(1.5);
        opacity: 1;
    }
    100% {
        transform: translateY(-50%) scale(2);
        opacity: 0;
    }
}

@keyframes sparklePop {
    0% {
        transform: scale(0);
        opacity: 0;
    }
    50% {
        transform: scale(1.2);
        opacity: 1;
    }
    100% {
        transform: scale(1.5);
        opacity: 0;
    }
}

@keyframes liquidSlosh {
    0%, 100% { transform: translateX(0) scaleY(1); }
    25% { transform: translateX(-2px) scaleY(1.05); }
    75% { transform: translateX(2px) scaleY(0.95); }
}

@keyframes aromaSparkle {
    0% {
        transform: translateY(0) scale(0.5);
        opacity: 0;
    }
    50% {
        transform: translateY(-15px) scale(1);
        opacity: 1;
    }
    100% {
        transform: translateY(-30px) scale(0.5);
        opacity: 0;
    }
}

@keyframes assistantHover {
    0%, 100% { transform: translateY(0px) rotateX(0deg) rotateY(0deg) scale(1); }
    33% { transform: translateY(-20px) rotateX(10deg) rotateY(15deg) scale(1.08); }
    66% { transform: translateY(-10px) rotateX(-5deg) rotateY(20deg) scale(1.05); }
}

@keyframes cupHover {
    to {
        transform: rotateX(15deg) rotateY(20deg) translateZ(8px);
    }
}

.moonlight-brewing-indicator {
    display: flex;
    align-items: center;
    gap: 15px;
    color: #D7CCC8;
}

.moonlight-coffee-cup {
    width: 25px;
    height: 30px;
    background: #D7CCC8;
    border-radius: 0 0 10px 10px;
    position: relative;
    overflow: hidden;
}

.moonlight-liquid {
    position: absolute;
    top: 4px;
    left: 3px;
    right: 3px;
    height: 18px;
    background: #6F4E37;
    border-radius: 0 0 8px 8px;
    animation: moonlightLiquidPulse 2s ease-in-out infinite;
}

.moonlight-foam {
    position: absolute;
    top: 0;
    left: 3px;
    right: 3px;
    height: 5px;
    background: #F5F5F5;
    border-radius: 50% 50% 3px 3px;
}

.moonlight-steam {
    position: absolute;
    top: -8px;
    left: 10px;
    width: 5px;
    height: 12px;
    background: linear-gradient(to top, transparent, rgba(255,255,255,0.6), transparent);
    border-radius: 5px;
    animation: moonlightSteam 2s ease-in-out infinite;
}

@keyframes moonlightLiquidPulse {
    0%, 100% { height: 18px; }
    50% { height: 22px; }
}

@keyframes moonlightSteam {
    0% { transform: translateY(0) scale(0.8); opacity: 0; }
    50% { transform: translateY(-8px) scale(1.2); opacity: 0.6; }
    100% { transform: translateY(-16px) scale(1.5); opacity: 0; }
}

.moonlight-sparkle-hover {
    z-index: 10;
}
`;

// Inject additional styles
if (!document.querySelector('#moonlight-animations')) {
    const styleSheet = document.createElement('style');
    styleSheet.id = 'moonlight-animations';
    styleSheet.textContent = additionalStyles;
    document.head.appendChild(styleSheet);
}

// Export functions for potential module use
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        initMoonlightCafe,
        addMessage,
        showTypingIndicator,
        hideTypingIndicator,
        scrollToBottom
    };
}