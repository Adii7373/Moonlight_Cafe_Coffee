// Enhanced Dashboard JavaScript with Search Auto-Scroll
class CoffeeDashboard {
    constructor() {
        this.coffeeItems = [];
        this.filteredItems = [];
        this.currentTheme = 'dark';
        this.searchTimeout = null;
        this.currentHighlightedIndex = -1;
        
        this.init();
    }

    init() {
        this.initializeCoffeeItems();
        this.setupEventListeners();
        this.loadTheme();
        this.setupIntersectionObserver();
        this.initializeLoadingScreen();
        
        console.log('BrewMaster Dashboard initialized successfully!');
    }

    initializeCoffeeItems() {
        this.coffeeItems = Array.from(document.querySelectorAll('.coffee-item'));
        this.filteredItems = [...this.coffeeItems];
    }

    setupEventListeners() {
        // Theme Toggle
        this.setupThemeToggle();
        
        // Search Functionality
        this.setupSearch();
        
        // Modal Functionality
        this.setupModal();
        
        // Scroll and Navigation
        this.setupScrollEffects();
        
        // Loading and Performance
        this.setupPerformanceOptimizations();
    }

    setupThemeToggle() {
        const themeToggle = document.getElementById('themeToggle');
        const themeIcon = themeToggle.querySelector('i');
        
        themeToggle.addEventListener('click', () => {
            this.currentTheme = this.currentTheme === 'dark' ? 'light' : 'dark';
            document.body.setAttribute('data-theme', this.currentTheme);
            
            // Update icon with smooth transition
            if (this.currentTheme === 'light') {
                themeIcon.className = 'fas fa-moon';
            } else {
                themeIcon.className = 'fas fa-sun';
            }
            
            // Add orb animation
            const themeOrb = themeToggle.querySelector('.theme-orb');
            themeOrb.style.animation = 'none';
            setTimeout(() => {
                themeOrb.style.animation = 'pulse 0.5s ease';
            }, 10);
            
            this.saveTheme();
        });
    }

    setupSearch() {
        const coffeeSearch = document.getElementById('coffeeSearch');
        const searchResults = document.getElementById('searchResults');
        const searchLoader = document.querySelector('.search-loader');

        coffeeSearch.addEventListener('input', (e) => {
            this.handleSearchInput(e.target.value, searchResults, searchLoader);
        });

        coffeeSearch.addEventListener('keydown', (e) => {
            this.handleSearchNavigation(e, searchResults);
        });

        // Close search when clicking outside
        document.addEventListener('click', (e) => {
            if (!e.target.closest('.search-container')) {
                searchResults.classList.remove('active');
            }
        });
    }

    handleSearchInput(query, searchResults, searchLoader) {
        clearTimeout(this.searchTimeout);
        
        if (query.length === 0) {
            this.clearSearch();
            return;
        }

        // Show loading
        searchLoader.classList.add('active');

        this.searchTimeout = setTimeout(() => {
            const results = this.performSearch(query);
            this.displaySearchResults(results, query, searchResults);
            this.highlightAndScrollToFirstMatch(results);
            searchLoader.classList.remove('active');
        }, 300);
    }

    performSearch(query) {
        const searchTerm = query.toLowerCase().trim();
        
        return this.coffeeItems.filter(item => {
            const name = item.getAttribute('data-name').toLowerCase();
            const description = item.getAttribute('data-description').toLowerCase();
            const tags = Array.from(item.querySelectorAll('.detail-tag'))
                .map(tag => tag.textContent.toLowerCase());
            
            return name.includes(searchTerm) || 
                   description.includes(searchTerm) ||
                   tags.some(tag => tag.includes(searchTerm));
        });
    }

    displaySearchResults(results, query, container) {
        if (results.length === 0) {
            container.innerHTML = this.createNoResultsHTML(query);
            container.classList.add('active');
            return;
        }

        container.innerHTML = results.map((item, index) => 
            this.createSearchResultHTML(item, index)
        ).join('');

        this.currentHighlightedIndex = 0;
        this.updateHighlightedResults(container);
        container.classList.add('active');

        // Add click events to search results
        container.querySelectorAll('.search-result-item').forEach((resultItem, index) => {
            resultItem.addEventListener('click', () => {
                this.scrollToCoffeeItem(results[index]);
                this.clearSearch();
            });
        });
    }

    createSearchResultHTML(item, index) {
        const name = item.getAttribute('data-name');
        const price = item.getAttribute('data-price');
        const image = item.querySelector('.coffee-image').src;
        const description = item.getAttribute('data-description').substring(0, 80) + '...';

        return `
            <div class="search-result-item" data-index="${index}">
                <img src="${image}" alt="${name}" class="search-result-image">
                <div class="search-result-info">
                    <div class="search-result-name">${name}</div>
                    <div class="search-result-description">${description}</div>
                    <div class="search-result-price">₹${price}</div>
                </div>
                <div class="search-result-action">
                    <i class="fas fa-chevron-right"></i>
                </div>
            </div>
        `;
    }

    createNoResultsHTML(query) {
        return `
            <div class="no-results">
                <i class="fas fa-search"></i>
                <h3>No results found</h3>
                <p>We couldn't find any coffee matching "${query}"</p>
                <button class="btn-secondary" onclick="dashboard.clearSearch()">
                    Clear Search
                </button>
            </div>
        `;
    }

    handleSearchNavigation(e, searchResults) {
        const items = searchResults.querySelectorAll('.search-result-item');
        if (items.length === 0) return;

        switch (e.key) {
            case 'ArrowDown':
                e.preventDefault();
                this.currentHighlightedIndex = (this.currentHighlightedIndex + 1) % items.length;
                this.updateHighlightedResults(searchResults);
                break;
                
            case 'ArrowUp':
                e.preventDefault();
                this.currentHighlightedIndex = (this.currentHighlightedIndex - 1 + items.length) % items.length;
                this.updateHighlightedResults(searchResults);
                break;
                
            case 'Enter':
                e.preventDefault();
                this.selectHighlightedResult(searchResults);
                break;
                
            case 'Escape':
                this.clearSearch();
                break;
        }
    }

    updateHighlightedResults(container) {
        const items = container.querySelectorAll('.search-result-item');
        items.forEach((item, index) => {
            item.classList.toggle('highlighted', index === this.currentHighlightedIndex);
            
            // Scroll into view if needed
            if (index === this.currentHighlightedIndex) {
                item.scrollIntoView({ block: 'nearest', behavior: 'smooth' });
            }
        });
    }

    selectHighlightedResult(searchResults) {
        const items = searchResults.querySelectorAll('.search-result-item');
        if (items.length > 0 && this.currentHighlightedIndex >= 0) {
            const selectedItem = items[this.currentHighlightedIndex];
            const selectedIndex = parseInt(selectedItem.getAttribute('data-index'));
            const selectedCoffeeItem = this.filteredItems[selectedIndex];
            
            if (selectedCoffeeItem) {
                this.scrollToCoffeeItem(selectedCoffeeItem);
                this.clearSearch();
            }
        }
    }

    highlightAndScrollToFirstMatch(results) {
        // Remove previous highlights
        this.coffeeItems.forEach(item => {
            item.classList.remove('search-match');
        });

        // Add highlight animation to matching items
        results.forEach(item => {
            item.classList.add('search-match');
        });

        // Auto-scroll to first match
        if (results.length > 0) {
            setTimeout(() => {
                this.scrollToCoffeeItem(results[0]);
            }, 100);
        }
    }

    scrollToCoffeeItem(item) {
        const headerOffset = 100;
        const elementPosition = item.getBoundingClientRect().top;
        const offsetPosition = elementPosition + window.pageYOffset - headerOffset;

        window.scrollTo({
            top: offsetPosition,
            behavior: 'smooth'
        });

        // Add extra highlight effect
        this.enhanceItemHighlight(item);
    }

    enhanceItemHighlight(item) {
        item.style.animation = 'searchMatchPulse 2s ease-in-out';
        
        // Create ripple effect
        const ripple = document.createElement('div');
        ripple.style.cssText = `
            position: absolute;
            top: 50%;
            left: 50%;
            width: 0;
            height: 0;
            border-radius: 50%;
            background: rgba(255, 215, 0, 0.3);
            transform: translate(-50%, -50%);
            animation: ripple 1s ease-out;
            pointer-events: none;
            z-index: 10;
        `;
        
        item.style.position = 'relative';
        item.appendChild(ripple);
        
        setTimeout(() => {
            item.style.animation = '';
            ripple.remove();
        }, 2000);
    }

    clearSearch() {
        const coffeeSearch = document.getElementById('coffeeSearch');
        const searchResults = document.getElementById('searchResults');
        
        coffeeSearch.value = '';
        searchResults.classList.remove('active');
        
        this.coffeeItems.forEach(item => {
            item.classList.remove('search-match');
        });
        
        this.currentHighlightedIndex = -1;
    }

    setupModal() {
        const coffeeModal = document.getElementById('coffeeModal');
        const closeModal = document.getElementById('closeModal');

        // Add click event to coffee items
        this.coffeeItems.forEach(item => {
            item.addEventListener('click', (e) => {
                if (!e.target.closest('.search-results')) {
                    this.openCoffeeModal(item);
                }
            });
        });

        closeModal.addEventListener('click', () => this.closeCoffeeModal());

        coffeeModal.addEventListener('click', (e) => {
            if (e.target === coffeeModal || e.target.classList.contains('modal-backdrop')) {
                this.closeCoffeeModal();
            }
        });

        // Keyboard navigation for modal
        document.addEventListener('keydown', (e) => {
            if (e.key === 'Escape' && coffeeModal.classList.contains('active')) {
                this.closeCoffeeModal();
            }
        });
    }

    openCoffeeModal(coffeeItem) {
        const coffeeModal = document.getElementById('coffeeModal');
        const name = coffeeItem.getAttribute('data-name');
        const price = coffeeItem.getAttribute('data-price');
        const description = coffeeItem.getAttribute('data-description');
        const image = coffeeItem.querySelector('.coffee-image').src;

        // Update modal content
        document.getElementById('modalName').textContent = name;
        document.getElementById('modalPrice').textContent = `₹${price}`;
        document.getElementById('modalDescription').textContent = description;
        document.getElementById('modalImage').src = image;

        // Show modal with animation
        coffeeModal.classList.add('active');
        document.body.style.overflow = 'hidden';

        // Add entrance animation
        const modalContent = document.querySelector('.modal-content');
        modalContent.style.animation = 'modalSlideIn 0.4s cubic-bezier(0.25, 0.46, 0.45, 0.94)';
    }

    closeCoffeeModal() {
        const coffeeModal = document.getElementById('coffeeModal');
        coffeeModal.classList.remove('active');
        document.body.style.overflow = 'auto';
    }

    setupScrollEffects() {
        const scrollToTopBtn = document.getElementById('scrollToTop');
        
        // Scroll to top
        scrollToTopBtn.addEventListener('click', () => {
            window.scrollTo({
                top: 0,
                behavior: 'smooth'
            });
        });
        
        // Show/hide scroll to top button
        window.addEventListener('scroll', () => {
            if (window.pageYOffset > 300) {
                scrollToTopBtn.classList.add('visible');
            } else {
                scrollToTopBtn.classList.remove('visible');
            }
            
            // Update nav background on scroll
            this.updateNavOnScroll();
        });
    }

    updateNavOnScroll() {
        const nav = document.querySelector('.top-nav');
        if (window.scrollY > 50) {
            nav.classList.add('scrolled');
        } else {
            nav.classList.remove('scrolled');
        }
    }

    setupIntersectionObserver() {
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('animate-in');
                }
            });
        }, {
            threshold: 0.1,
            rootMargin: '0px 0px -50px 0px'
        });
        
        // Observe coffee items for animation
        this.coffeeItems.forEach(item => {
            observer.observe(item);
        });
    }

    initializeLoadingScreen() {
        const loadingScreen = document.getElementById('loadingScreen');
        
        // Simulate loading process
        setTimeout(() => {
            loadingScreen.classList.add('hidden');
            setTimeout(() => {
                loadingScreen.remove();
            }, 500);
        }, 2000);
    }

    setupPerformanceOptimizations() {
        // Debounce scroll events
        this.debouncedScroll = this.debounce(() => {
            this.updateNavOnScroll();
        }, 10);
        
        window.addEventListener('scroll', this.debouncedScroll);
    }

    debounce(func, wait) {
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

    loadTheme() {
        const savedTheme = localStorage.getItem('brewmaster-theme') || 'dark';
        this.currentTheme = savedTheme;
        document.body.setAttribute('data-theme', savedTheme);
        
        const themeIcon = document.querySelector('#themeToggle i');
        if (savedTheme === 'light') {
            themeIcon.className = 'fas fa-moon';
        }
    }

    saveTheme() {
        localStorage.setItem('brewmaster-theme', this.currentTheme);
    }
}

// Initialize dashboard when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    window.dashboard = new CoffeeDashboard();
    
    // Enhanced console logging
    console.log('%cBrewMaster Dashboard%c 🚀', 
        'color: #FFD700; font-size: 20px; font-weight: bold;', 
        'color: #8B7355; font-size: 20px;'
    );
    console.log('Advanced coffee dashboard initialized with enhanced features!');
});

// Error handling
window.addEventListener('error', (e) => {
    console.error('Dashboard Error:', e.error);
});