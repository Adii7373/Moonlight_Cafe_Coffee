// Theme Management
class ThemeManager {
    constructor() {
        this.currentTheme = localStorage.getItem('theme') || 'light';
        this.init();
    }

    init() {
        this.applyTheme(this.currentTheme);
        this.bindEvents();
    }

    applyTheme(theme) {
        document.documentElement.setAttribute('data-theme', theme);
        localStorage.setItem('theme', theme);
        this.updateToggleButton(theme);
    }

    updateToggleButton(theme) {
        const toggle = document.getElementById('themeToggle');
        if (toggle) {
            const icon = toggle.querySelector('i');
            const text = toggle.querySelector('span');
            
            if (theme === 'dark') {
                icon.className = 'fas fa-sun';
                text.textContent = 'Light Mode';
            } else {
                icon.className = 'fas fa-moon';
                text.textContent = 'Dark Mode';
            }
        }
    }

    toggleTheme() {
        this.currentTheme = this.currentTheme === 'light' ? 'dark' : 'light';
        this.applyTheme(this.currentTheme);
        this.animateThemeTransition();
    }

    animateThemeTransition() {
        document.documentElement.style.transition = 'all 0.5s cubic-bezier(0.4, 0, 0.2, 1)';
        setTimeout(() => {
            document.documentElement.style.transition = '';
        }, 500);
    }

    bindEvents() {
        const toggle = document.getElementById('themeToggle');
        if (toggle) {
            toggle.addEventListener('click', () => this.toggleTheme());
        }
    }
}

// Search and Filter Functionality
class SearchManager {
    constructor() {
        this.init();
    }

    init() {
        this.bindSearch();
        this.addHoverEffects();
    }

    bindSearch() {
        const searchInput = document.getElementById('searchInput');
        if (searchInput) {
            searchInput.addEventListener('input', (e) => {
                this.filterTable(e.target.value.toLowerCase());
            });
        }
    }

    filterTable(searchTerm) {
        const rows = document.querySelectorAll('.order-row');
        let hasResults = false;

        rows.forEach((row, index) => {
            const text = row.textContent.toLowerCase();
            const isVisible = text.includes(searchTerm);
            row.style.display = isVisible ? '' : 'none';
            
            if (isVisible) {
                hasResults = true;
                // Add delay for staggered appearance
                row.style.animationDelay = `${index * 0.1}s`;
                this.highlightMatch(row, searchTerm);
            }
        });

        this.toggleNoResults(!hasResults);
    }

    highlightMatch(row, searchTerm) {
        if (!searchTerm) {
            // Remove highlights if no search term
            row.querySelectorAll('.search-highlight').forEach(el => {
                el.outerHTML = el.innerHTML;
            });
            return;
        }

        const cells = row.querySelectorAll('td');
        cells.forEach(cell => {
            const textContent = cell.textContent;
            const regex = new RegExp(`(${this.escapeRegex(searchTerm)})`, 'gi');
            const highlighted = textContent.replace(regex, '<mark class="search-highlight">$1</mark>');
            cell.innerHTML = highlighted;
        });
    }

    escapeRegex(string) {
        return string.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
    }

    toggleNoResults(show) {
        let noResults = document.querySelector('.no-results');
        
        if (show && !noResults) {
            noResults = document.createElement('div');
            noResults.className = 'no-results empty-state';
            noResults.innerHTML = `
                <div class="empty-icon">
                    <i class="fas fa-search"></i>
                </div>
                <h3>No Orders Found</h3>
                <p>Try adjusting your search terms</p>
            `;
            
            const tableContainer = document.querySelector('.table-container');
            tableContainer.appendChild(noResults);
        } else if (!show && noResults) {
            noResults.remove();
        }
    }

    addHoverEffects() {
        const rows = document.querySelectorAll('.order-row');
        
        rows.forEach(row => {
            row.addEventListener('mouseenter', (e) => {
                const target = e.currentTarget;
                target.style.zIndex = '10';
            });
            
            row.addEventListener('mouseleave', (e) => {
                const target = e.currentTarget;
                target.style.zIndex = '';
            });
        });
    }
}

// Button Animations
class ButtonAnimator {
    constructor() {
        this.init();
    }

    init() {
        this.bindButtonEffects();
        this.addRippleEffects();
    }

    bindButtonEffects() {
        const buttons = document.querySelectorAll('.theme-toggle, .back-button');
        
        buttons.forEach(button => {
            button.addEventListener('mouseenter', (e) => {
                this.animateHover(e.target);
            });
            
            button.addEventListener('mouseleave', (e) => {
                this.animateLeave(e.target);
            });
            
            button.addEventListener('click', (e) => {
                this.animateClick(e.target);
            });
        });
    }

    animateHover(button) {
        button.style.transform = 'translateY(-2px) scale(1.05)';
        button.style.boxShadow = '0 12px 30px rgba(0, 0, 0, 0.2)';
    }

    animateLeave(button) {
        button.style.transform = 'translateY(0) scale(1)';
        button.style.boxShadow = '';
    }

    animateClick(button) {
        button.style.transform = 'scale(0.95)';
        setTimeout(() => {
            button.style.transform = '';
        }, 150);
    }

    addRippleEffects() {
        document.addEventListener('click', function(e) {
            const target = e.target.closest('.theme-toggle, .back-button');
            
            if (target) {
                const ripple = document.createElement('span');
                const rect = target.getBoundingClientRect();
                const size = Math.max(rect.width, rect.height);
                const x = e.clientX - rect.left - size / 2;
                const y = e.clientY - rect.top - size / 2;
                
                ripple.style.cssText = `
                    position: absolute;
                    border-radius: 50%;
                    background: rgba(255, 255, 255, 0.6);
                    transform: scale(0);
                    animation: ripple-animation 0.6s linear;
                    width: ${size}px;
                    height: ${size}px;
                    left: ${x}px;
                    top: ${y}px;
                    pointer-events: none;
                `;
                
                target.style.position = 'relative';
                target.style.overflow = 'hidden';
                target.appendChild(ripple);
                
                setTimeout(() => {
                    ripple.remove();
                }, 600);
            }
        });
    }
}

// Initialize all functionality when DOM is loaded
document.addEventListener('DOMContentLoaded', function() {
    // Add ripple animation styles
    const styleSheet = document.createElement('style');
    styleSheet.textContent = `
        @keyframes ripple-animation {
            to {
                transform: scale(4);
                opacity: 0;
            }
        }
        
        .no-results {
            margin-top: 20px;
            animation: fadeIn 0.5s ease-out;
        }
    `;
    document.head.appendChild(styleSheet);

    // Initialize managers
    new ThemeManager();
    new SearchManager();
    new ButtonAnimator();

    console.log('Order Dashboard initialized successfully');
});