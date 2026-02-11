// ========================================
// FOOD DELIVERY APP - INTERACTIVE FEATURES
// ========================================

// --- CART MANAGEMENT ---
let cartItems = [];
let cartCount = 0;

// --- USER MANAGEMENT ---
let currentUser = null;

function initializeApp() {
    // Load cart from localStorage
    loadCart();
    updateCartBadge();

    // Load user session
    loadUserSession();
    updateUserProfile();

    // Initialize page transitions
    initPageTransitions();

    // Mobile menu toggle
    initMobileMenu();
}

// --- CART FUNCTIONS ---
function addToCart(item) {
    const existingItem = cartItems.find(i => i.id === item.id);

    if (existingItem) {
        existingItem.quantity += 1;
    } else {
        cartItems.push({ ...item, quantity: 1 });
    }

    cartCount++;
    updateCartBadge();
    saveCart();
    showNotification('Item added to cart!', 'success');
    animateCartBadge();
}

function removeFromCart(itemId) {
    const itemIndex = cartItems.findIndex(i => i.id === itemId);
    if (itemIndex > -1) {
        cartCount -= cartItems[itemIndex].quantity;
        cartItems.splice(itemIndex, 1);
        updateCartBadge();
        saveCart();
        renderCart();
    }
}

function updateQuantity(itemId, change) {
    const item = cartItems.find(i => i.id === itemId);
    if (item) {
        item.quantity += change;
        if (item.quantity <= 0) {
            removeFromCart(itemId);
        } else {
            cartCount += change;
            updateCartBadge();
            saveCart();
            renderCart();
        }
    }
}

function updateCartBadge() {
    const badge = document.querySelector('.cart-badge-count');
    if (badge) {
        badge.textContent = cartCount;
        badge.style.display = cartCount > 0 ? 'flex' : 'none';
    }
}

function animateCartBadge() {
    const badge = document.querySelector('.cart-badge-count');
    if (badge) {
        badge.style.animation = 'none';
        setTimeout(() => {
            badge.style.animation = 'bounceIn 0.5s ease';
        }, 10);
    }
}

function toggleCart() {
    const sidebar = document.querySelector('.cart-sidebar');
    const overlay = document.querySelector('.cart-overlay');

    if (sidebar && overlay) {
        sidebar.classList.toggle('active');
        overlay.classList.toggle('active');

        if (sidebar.classList.contains('active')) {
            renderCart();
            document.body.style.overflow = 'hidden';
        } else {
            document.body.style.overflow = '';
        }
    }
}

function renderCart() {
    const cartContainer = document.querySelector('.cart-items-container');
    if (!cartContainer) return;

    if (cartItems.length === 0) {
        cartContainer.innerHTML = `
            <div class="empty-cart" style="text-align: center; padding: 2rem;">
                <p style="font-size: 1.2rem; color: #999;">Your cart is empty</p>
                <p style="margin-top: 0.5rem;">Add some delicious food!</p>
            </div>
        `;
        updateCartTotal();
        return;
    }

    cartContainer.innerHTML = cartItems.map(item => `
        <div class="cart-item" style="display: flex; gap: 1rem; padding: 1rem; border-bottom: 1px solid #eee;">
            <img src="${item.image || 'images/placeholder-food.jpg'}" alt="${item.name}" 
                 style="width: 80px; height: 80px; object-fit: cover; border-radius: 8px;">
            <div style="flex: 1;">
                <h4>${item.name}</h4>
                <p style="color: var(--primary-orange); font-weight: 600;">₹${(item.price * 80).toFixed(0)}</p>
                <div class="quantity-controls" style="display: flex; gap: 0.5rem; align-items: center; margin-top: 0.5rem;">
                    <button onclick="updateQuantity('${item.id}', -1)" class="btn-quantity" 
                            style="width: 30px; height: 30px; border: none; background: #f0f0f0; border-radius: 50%; cursor: pointer;">-</button>
                    <span>${item.quantity}</span>
                    <button onclick="updateQuantity('${item.id}', 1)" class="btn-quantity"
                            style="width: 30px; height: 30px; border: none; background: #f0f0f0; border-radius: 50%; cursor: pointer;">+</button>
                </div>
            </div>
            <button onclick="removeFromCart('${item.id}')" 
                    style="border: none; background: none; color: #e63946; cursor: pointer; font-size: 1.5rem;">×</button>
        </div>
    `).join('');

    updateCartTotal();
}

function updateCartTotal() {
    const totalElement = document.querySelector('.cart-total');
    if (totalElement) {
        const total = cartItems.reduce((sum, item) => sum + (item.price * item.quantity), 0);
        totalElement.textContent = `₹${(total * 80).toFixed(0)}`;
    }
}

function saveCart() {
    localStorage.setItem('cart', JSON.stringify(cartItems));
    localStorage.setItem('cartCount', cartCount.toString());
}

function loadCart() {
    const savedCart = localStorage.getItem('cart');
    const savedCount = localStorage.getItem('cartCount');

    if (savedCart) {
        cartItems = JSON.parse(savedCart);
    }
    if (savedCount) {
        cartCount = parseInt(savedCount);
    }
}

function clearCart() {
    cartItems = [];
    cartCount = 0;
    updateCartBadge();
    saveCart();
    renderCart();
}

// --- NOTIFICATION SYSTEM ---
function showNotification(message, type = 'info') {
    const notification = document.createElement('div');
    notification.className = `notification notification-${type}`;
    notification.textContent = message;
    notification.style.cssText = `
        position: fixed;
        top: 100px;
        right: 20px;
        padding: 1rem 1.5rem;
        background: ${type === 'success' ? '#06d6a0' : '#ff6b35'};
        color: white;
        border-radius: 8px;
        box-shadow: 0 4px 16px rgba(0,0,0,0.2);
        z-index: 9999;
        animation: slideInRight 0.3s ease;
    `;

    document.body.appendChild(notification);

    setTimeout(() => {
        notification.style.animation = 'fadeOut 0.3s ease';
        setTimeout(() => notification.remove(), 300);
    }, 3000);
}

// --- PAGE TRANSITIONS ---
function initPageTransitions() {
    document.querySelectorAll('a:not([target="_blank"])').forEach(link => {
        link.addEventListener('click', function (e) {
            const href = this.getAttribute('href');
            if (href && !href.startsWith('#') && !href.startsWith('javascript:')) {
                e.preventDefault();
                document.body.style.animation = 'fadeOut 0.3s ease';
                setTimeout(() => {
                    window.location.href = href;
                }, 300);
            }
        });
    });
}

// --- MOBILE MENU ---
function initMobileMenu() {
    const createMobileToggle = () => {
        const navbar = document.querySelector('.navbar-container');
        if (!navbar || document.querySelector('.mobile-toggle')) return;

        const toggle = document.createElement('button');
        toggle.className = 'mobile-toggle';
        toggle.innerHTML = '☰';
        toggle.style.cssText = `
            display: none;
            background: none;
            border: none;
            color: white;
            font-size: 1.5rem;
            cursor: pointer;
        `;

        navbar.appendChild(toggle);

        toggle.addEventListener('click', () => {
            const menu = document.querySelector('.navbar-menu');
            if (menu) {
                menu.style.display = menu.style.display === 'flex' ? 'none' : 'flex';
            }
        });
    };

    createMobileToggle();
}

// --- LOADING SPINNER ---
function showLoading() {
    const overlay = document.createElement('div');
    overlay.className = 'spinner-overlay';
    overlay.id = 'loading-overlay';
    overlay.innerHTML = '<div class="spinner"></div>';
    document.body.appendChild(overlay);
}

function hideLoading() {
    const overlay = document.getElementById('loading-overlay');
    if (overlay) {
        overlay.remove();
    }
}

// --- ORDER TRACKING ---
function updateOrderProgress(step) {
    const steps = document.querySelectorAll('.progress-step');
    const line = document.querySelector('.progress-line-filled');

    steps.forEach((stepEl, index) => {
        if (index < step) {
            stepEl.classList.add('completed');
            stepEl.classList.remove('active');
        } else if (index === step) {
            stepEl.classList.add('active');
            stepEl.classList.remove('completed');
        } else {
            stepEl.classList.remove('completed', 'active');
        }
    });

    if (line) {
        const percentage = (step / (steps.length - 1)) * 100;
        line.style.width = percentage + '%';
    }
}

// --- FORM VALIDATION ---
function validateForm(formId) {
    const form = document.getElementById(formId);
    if (!form) return false;

    const inputs = form.querySelectorAll('input[required], select[required], textarea[required]');
    let isValid = true;

    inputs.forEach(input => {
        if (!input.value.trim()) {
            input.style.borderColor = '#e63946';
            isValid = false;
        } else {
            input.style.borderColor = '';
        }
    });

    return isValid;
}

// --- SEARCH FUNCTIONALITY ---
function searchRestaurants(query) {
    const restaurants = document.querySelectorAll('.restaurant-card');
    query = query.toLowerCase();

    restaurants.forEach(card => {
        const name = card.querySelector('h3')?.textContent.toLowerCase() || '';
        const cuisine = card.querySelector('.cuisine')?.textContent.toLowerCase() || '';

        if (name.includes(query) || cuisine.includes(query)) {
            card.style.display = '';
        } else {
            card.style.display = 'none';
        }
    });
}

// --- IMAGE LAZY LOADING ---
function lazyLoadImages() {
    const images = document.querySelectorAll('img[data-src]');

    const imageObserver = new IntersectionObserver((entries, observer) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                const img = entry.target;
                img.src = img.dataset.src;
                img.removeAttribute('data-src');
                observer.unobserve(img);
            }
        });
    });

    images.forEach(img => imageObserver.observe(img));
}

// --- USER SESSION MANAGEMENT ---
function loadUserSession() {
    const savedUser = localStorage.getItem('currentUser');
    if (savedUser) {
        currentUser = JSON.parse(savedUser);
    }
}

function updateUserProfile() {
    const profileSection = document.getElementById('userProfileSection');
    const loginPrompt = document.getElementById('loginPromptSection');

    if (!profileSection || !loginPrompt) return;

    if (currentUser && currentUser.email) {
        // User is logged in - show profile
        profileSection.style.display = 'block';
        loginPrompt.style.display = 'none';

        // Update profile information
        const nameEl = document.getElementById('userName');
        const emailEl = document.getElementById('userEmail');
        const initialEl = document.getElementById('userInitial');

        if (nameEl) nameEl.textContent = currentUser.name || currentUser.email.split('@')[0];
        if (emailEl) emailEl.textContent = currentUser.email;
        if (initialEl) initialEl.textContent = (currentUser.name || currentUser.email).charAt(0).toUpperCase();
    } else {
        // User is not logged in - show login prompt
        profileSection.style.display = 'none';
        loginPrompt.style.display = 'block';
    }
}

function signOut() {
    // Confirm sign out
    if (confirm('Are you sure you want to sign out?')) {
        // Clear user session
        currentUser = null;
        localStorage.removeItem('currentUser');

        // Update profile display
        updateUserProfile();

        // Show notification
        showNotification('You have been signed out successfully', 'info');

        // Optionally redirect to home page after a delay
        setTimeout(() => {
            if (window.location.pathname !== '/index.jsp' && !window.location.pathname.endsWith('/')) {
                window.location.href = 'index.jsp';
            }
        }, 1000);
    }
}

function handleLogin(email, name) {
    // Save user to session
    currentUser = {
        email: email,
        name: name || email.split('@')[0],
        loginTime: new Date().toISOString()
    };

    localStorage.setItem('currentUser', JSON.stringify(currentUser));
    updateUserProfile();
    showNotification('Welcome back, ' + currentUser.name + '!', 'success');
}

// --- INITIALIZE ON PAGE LOAD ---
document.addEventListener('DOMContentLoaded', initializeApp);

// Close cart when clicking overlay
document.addEventListener('click', function (e) {
    if (e.target.classList.contains('cart-overlay')) {
        toggleCart();
    }
});

// Add fadeOut animation to CSS dynamically
const style = document.createElement('style');
style.textContent = `
    @keyframes fadeOut {
        to {
            opacity: 0;
            transform: scale(0.95);
        }
    }
`;
document.head.appendChild(style);
