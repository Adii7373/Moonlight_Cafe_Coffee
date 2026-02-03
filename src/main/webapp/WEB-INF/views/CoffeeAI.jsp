<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>
    
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>    
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Moonlight Cafe - AI Coffee Assistant</title>
<link rel="stylesheet" href="staticfiles/Css/aidesign.css">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>

<div class="moonlight-background"></div>
<div class="coffee-steam-animation"></div>
<div class="moonlight-glow"></div>

<div class="moonlight-container">
    <!-- 3D AI Assistant Floating -->
    <div class="ai-assistant-3d">
        <div class="assistant-avatar">
            <div class="coffee-cup">
                <div class="cup-handle"></div>
                <div class="coffee-liquid"></div>
                <div class="coffee-foam"></div>
                <div class="steam steam-1"></div>
                <div class="steam steam-2"></div>
                <div class="steam steam-3"></div>
                <div class="moonlight-reflection"></div>
            </div>
        </div>
        <div class="assistant-glow"></div>
        <div class="moonlight-sparkles">
            <div class="sparkle s1"></div>
            <div class="sparkle s2"></div>
            <div class="sparkle s3"></div>
            <div class="sparkle s4"></div>
        </div>
    </div>

    <!-- Header with Moonlight Cafe Theme -->
    <div class="moonlight-header">
        <div class="header-content">
            <div class="moonlight-avatar">
                <div class="moon-icon">
                    <i class="fas fa-moon"></i>
                </div>
                <div class="coffee-decoration">
                    <div class="coffee-bean bean-1"></div>
                    <div class="coffee-bean bean-2"></div>
                    <div class="coffee-bean bean-3"></div>
                </div>
                <div class="avatar-glow"></div>
            </div>
            <div class="header-text">
                <h1>Moonlight Cafe AI Assistant</h1>
                <p>Your premium coffee experience under the moonlight</p>
            </div>
        </div>
        <div class="moonlight-pattern"></div>
        <div class="header-stars">
            <div class="star star-1"></div>
            <div class="star star-2"></div>
            <div class="star star-3"></div>
            <div class="star star-4"></div>
        </div>
    </div>

    <!-- Main Content -->
    <div class="moonlight-main">
        <!-- Coffee List Section -->
        <div class="coffee-section">
            <div class="section-header">
                <div class="moonlight-icon-animated">
                    <i class="fas fa-mug-hot"></i>
                    <div class="icon-glow"></div>
                </div>
                <h2>Premium Moonlight Blends</h2>
                <div class="moonlight-divider"></div>
            </div>
            <div class="coffee-grid">
                <c:forEach var="c" items="${coffees}">
                    <div class="coffee-card">
                        <div class="coffee-icon-3d">
                            <div class="coffee-cup-small">
                                <div class="cup-liquid"></div>
                                <div class="cup-foam"></div>
                                <div class="moonlight-highlight"></div>
                            </div>
                        </div>
                        <div class="coffee-info">
                            <h3>${c.name}</h3>
                            <p class="price">₹${c.price}</p>
                            <div class="coffee-tag">
                                <i class="fas fa-star"></i>
                                <span>Moonlight Special</span>
                            </div>
                        </div>
                        <div class="coffee-aroma"></div>
                        <div class="moonlight-card-glow"></div>
                    </div>
                </c:forEach>
            </div>
        </div>

        <!-- Chat Interface -->
        <div class="chat-section">
            <div class="chat-container">
                <div class="chat-header">
                    <div class="chat-icon-animated">
                        <i class="fas fa-comments"></i>
                        <div class="chat-icon-glow"></div>
                    </div>
                    <h3>Chat with Moonlight Barista</h3>
                    <div class="moonlight-divider-small"></div>
                </div>
                
                <div class="chat-messages" id="chatMessages">
                    <!-- AI Welcome Message -->
                    <div class="message ai-message">
                        <div class="message-avatar">
                            <div class="barista-avatar">
                                <i class="fas fa-robot"></i>
                                <div class="avatar-sparkle"></div>
                            </div>
                        </div>
                        <div class="message-content">
                            <p>Welcome to Moonlight Cafe! I'm your AI Barista, here to craft your perfect coffee experience under the moonlight. What celestial brew shall we create today?</p>
                            <div class="message-time">Just now</div>
                        </div>
                        <div class="message-glow"></div>
                    </div>
                    
                    <!-- Display AI Response -->
                    <c:if test="${not empty ai.Response}">
                        <div class="message ai-message">
                            <div class="message-avatar">
                                <div class="barista-avatar">
                                    <i class="fas fa-robot"></i>
                                    <div class="avatar-sparkle"></div>
                                </div>
                            </div>
                            <div class="message-content">
                                <p>${ai.Response}</p>
                                <div class="message-time">A moment ago</div>
                            </div>
                            <div class="message-glow"></div>
                        </div>
                    </c:if>
                </div>

                <!-- Quick Suggestions -->
                <div class="quick-suggestions">
                    <div class="suggestion-title">Moonlight Specials:</div>
                    <div class="suggestion-chips">
                        <button type="button" class="suggestion-chip" data-question="What's your signature moonlight blend?">
                            <i class="fas fa-moon"></i>
                            Signature Blend
                        </button>
                        <button type="button" class="suggestion-chip" data-question="Recommend a coffee under ₹200">
                            <i class="fas fa-rupee-sign"></i>
                            Regular Coffee
                        </button>
                        <button type="button" class="suggestion-chip" data-question="What's your strongest evening coffee?">
                            <i class="fas fa-star"></i>
                            Evening Brew
                        </button>
                        <button type="button" class="suggestion-chip" data-question="Show me your dessert coffees">
                            <i class="fas fa-ice-cream"></i>
                            Dessert Coffee
                        </button>
                    </div>
                </div>

                <!-- Input Form -->
                <form action="Coffeeai" method="post" class="chat-form" id="chatForm">
                    <div class="input-container">
                        <div class="input-group">
                            <div class="input-field">
                                <i class="fas fa-comment-dots input-icon"></i>
                                <input type="text" name="userMessage" id="userMessage" placeholder="Ask about our moonlight specials... What celestial brew calls to you?" required>
                                <div class="input-glow"></div>
                            </div>
                            <div class="input-field">
                                <i class="fas fa-indian-rupee-sign input-icon"></i>
                                <input type="number" name="maxPrice" id="maxPrice" placeholder="Your starlight budget in ₹ (optional)" step="1" min="0">
                                <div class="input-glow"></div>
                            </div>
                        </div>
                        <button type="submit" class="send-button">
                            <i class="fas fa-magic"></i>
                            <span>Brew with Magic</span>
                            <div class="button-glow"></div>
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <div class="moonlight-footer">
        <div class="footer-content">
            <p>Brewed with <span class="magic-text">Moonlight Magic</span> & Fresh Coffee Beans</p>
            <div class="footer-stars">
                <div class="tiny-star"></div>
                <div class="tiny-star"></div>
                <div class="tiny-star"></div>
            </div>
        </div>
    </div>
</div>

<script type="text/javascript" src="staticfiles/Js/aidesignJs.js"></script>
<script>
    // Function to handle suggestion chip clicks
    function handleSuggestionClick(event) {
        const button = event.currentTarget;
        const question = button.getAttribute('data-question');
        
        // Set the question in the userMessage input field
        const userMessageInput = document.getElementById('userMessage');
        if (userMessageInput) {
            userMessageInput.value = question;
            // Focus on the input field
            userMessageInput.focus();
        }
        
        // Optional: Add visual feedback
        button.classList.add('chip-clicked');
        setTimeout(() => {
            button.classList.remove('chip-clicked');
        }, 300);
    }

    // Attach event listeners to all suggestion chips
    document.addEventListener('DOMContentLoaded', function() {
        const suggestionChips = document.querySelectorAll('.suggestion-chip');
        
        suggestionChips.forEach(chip => {
            chip.addEventListener('click', handleSuggestionClick);
        });
        
        // Optional: Also allow pressing Enter to submit the form
        const userMessageInput = document.getElementById('userMessage');
        if (userMessageInput) {
            userMessageInput.addEventListener('keypress', function(e) {
                if (e.key === 'Enter') {
                    e.preventDefault();
                    document.getElementById('chatForm').submit();
                }
            });
        }
    });
</script>
</body>
</html>