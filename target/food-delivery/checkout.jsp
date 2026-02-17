<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Checkout - FoodExpress</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body class="page">
        <!-- Navbar -->
        <nav class="navbar">
            <div class="navbar-container">
                <a href="index.jsp" class="navbar-logo">🍕 FoodExpress</a>
                <ul class="navbar-menu">
                    <li><a href="index.jsp" class="navbar-link">Home</a></li>
                    <li><a href="restaurants.jsp" class="navbar-link">Restaurants</a></li>
                    <li><a href="menu.jsp" class="navbar-link">Menu</a></li>
                    <li><a href="login.jsp" class="navbar-link">Login</a></li>
                </ul>
            </div>
        </nav>

        <!-- Checkout Section -->
        <div class="container" style="padding-top: 120px; padding-bottom: 3rem;">
            <h1
                style="color: white; font-size: 2.5rem; font-weight: 800; margin-bottom: 2rem; animation: fadeInUp 0.6s ease;">
                Checkout
            </h1>

            <div class="grid grid-2" style="gap: 2rem; align-items: start;">
                <!-- Order Form -->
                <div class="card" style="animation: fadeInUp 0.6s ease 0.2s backwards;">
                    <h2 style="margin-bottom: 1.5rem;">Delivery Information</h2>

                    <form id="checkoutForm" onsubmit="handleCheckout(event)">
                        <div class="grid grid-2" style="gap: 1rem;">
                            <div class="form-group">
                                <label class="form-label" style="color: var(--text-dark);">First Name</label>
                                <input type="text" name="firstName" class="form-input"
                                    style="background: #f8f9fa; color: var(--text-dark); border-color: #ddd;"
                                    placeholder="John" required>
                            </div>

                            <div class="form-group">
                                <label class="form-label" style="color: var(--text-dark);">Last Name</label>
                                <input type="text" name="lastName" class="form-input"
                                    style="background: #f8f9fa; color: var(--text-dark); border-color: #ddd;"
                                    placeholder="Doe" required>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label" style="color: var(--text-dark);">Phone Number</label>
                            <input type="tel" name="phone" class="form-input"
                                style="background: #f8f9fa; color: var(--text-dark); border-color: #ddd;"
                                placeholder="+1 (555) 000-0000" required>
                        </div>

                        <div class="form-group">
                            <label class="form-label" style="color: var(--text-dark);">Delivery Address</label>
                            <input type="text" name="address" class="form-input"
                                style="background: #f8f9fa; color: var(--text-dark); border-color: #ddd;"
                                placeholder="123 Main St, Apt 4B" required>
                        </div>

                        <div class="grid grid-2" style="gap: 1rem;">
                            <div class="form-group">
                                <label class="form-label" style="color: var(--text-dark);">City</label>
                                <input type="text" name="city" class="form-input"
                                    style="background: #f8f9fa; color: var(--text-dark); border-color: #ddd;"
                                    placeholder="New York" required>
                            </div>

                            <div class="form-group">
                                <label class="form-label" style="color: var(--text-dark);">ZIP Code</label>
                                <input type="text" name="zip" class="form-input"
                                    style="background: #f8f9fa; color: var(--text-dark); border-color: #ddd;"
                                    placeholder="10001" required>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label" style="color: var(--text-dark);">Delivery Instructions
                                (Optional)</label>
                            <textarea name="instructions" class="form-input" rows="3"
                                style="background: #f8f9fa; color: var(--text-dark); border-color: #ddd; resize: vertical;"
                                placeholder="e.g., Ring the doorbell twice"></textarea>
                        </div>

                        <h3 style="margin: 2rem 0 1rem;">Payment Method</h3>

                        <div class="form-group">
                            <label class="form-label" style="color: var(--text-dark);">Card Number</label>
                            <input type="text" name="cardNumber" class="form-input"
                                style="background: #f8f9fa; color: var(--text-dark); border-color: #ddd;"
                                placeholder="1234 5678 9012 3456" required>
                        </div>

                        <div class="grid grid-2" style="gap: 1rem;">
                            <div class="form-group">
                                <label class="form-label" style="color: var(--text-dark);">Expiry Date</label>
                                <input type="text" name="expiry" class="form-input"
                                    style="background: #f8f9fa; color: var(--text-dark); border-color: #ddd;"
                                    placeholder="MM/YY" required>
                            </div>

                            <div class="form-group">
                                <label class="form-label" style="color: var(--text-dark);">CVV</label>
                                <input type="text" name="cvv" class="form-input"
                                    style="background: #f8f9fa; color: var(--text-dark); border-color: #ddd;"
                                    placeholder="123" required>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary"
                            style="width: 100%; margin-top: 1.5rem; padding: 1rem;">
                            Place Order
                        </button>
                    </form>
                </div>

                <!-- Order Summary -->
                <div class="card" style="position: sticky; top: 100px; animation: fadeInUp 0.6s ease 0.4s backwards;">
                    <h2 style="margin-bottom: 1.5rem;">Order Summary</h2>

                    <div id="checkoutItems" style="margin-bottom: 1.5rem;">
                        <!-- Items will be loaded here -->
                    </div>

                    <div style="border-top: 2px solid #eee; padding-top: 1rem;">
                        <div class="d-flex justify-between align-center mb-1">
                            <span>Subtotal:</span>
                            <span id="subtotal">₹0</span>
                        </div>
                        <div class="d-flex justify-between align-center mb-1">
                            <span>Delivery Fee:</span>
                            <span>₹40</span>
                        </div>
                        <div class="d-flex justify-between align-center mb-1">
                            <span>Tax:</span>
                            <span id="tax">₹0</span>
                        </div>
                        <div class="d-flex justify-between align-center mt-2"
                            style="font-size: 1.3rem; font-weight: 700; padding-top: 1rem; border-top: 2px solid #eee;">
                            <span>Total:</span>
                            <span id="grandTotal" style="color: var(--primary-orange);">₹0</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="js/app.js"></script>
        <script>
            // Load cart items on page load
            document.addEventListener('DOMContentLoaded', function () {
                loadCart();
                displayCheckoutItems();
            });

            function displayCheckoutItems() {
                const container = document.getElementById('checkoutItems');
                const subtotalEl = document.getElementById('subtotal');
                const taxEl = document.getElementById('tax');
                const grandTotalEl = document.getElementById('grandTotal');

                if (!cartItems || cartItems.length === 0) {
                    container.innerHTML = '<p style="color: #999; text-align: center;">Your cart is empty</p>';
                    return;
                }

                container.innerHTML = cartItems.map(item => `
                <div class="d-flex gap-1 mb-1" style="padding-bottom: 0.75rem; border-bottom: 1px solid #f0f0f0;">
                    <span style="flex: 1;">${item.name} × ${item.quantity}</span>
                    <span style="font-weight: 600;">₹${(item.price * 80 * item.quantity).toFixed(0)}</span>
                </div>
            `).join('');

                const subtotal = cartItems.reduce((sum, item) => sum + (item.price * item.quantity), 0);
                const deliveryFee = 3.99;
                const tax = subtotal * 0.08;
                const grandTotal = subtotal + deliveryFee + tax;

                subtotalEl.textContent = `₹${(subtotal * 80).toFixed(0)}`;
                taxEl.textContent = `₹${(tax * 80).toFixed(0)}`;
                grandTotalEl.textContent = `₹${(grandTotal * 80).toFixed(0)}`;
            }

            function handleCheckout(event) {
                event.preventDefault();

                if (!validateForm('checkoutForm')) {
                    showNotification('Please fill in all required fields', 'error');
                    return;
                }

                if (!cartItems || cartItems.length === 0) {
                    showNotification('Your cart is empty!', 'error');
                    return;
                }

                showLoading();

                // Simulate order processing
                setTimeout(() => {
                    hideLoading();

                    // Generate order ID
                    const orderId = 'ORD' + Math.random().toString(36).substr(2, 9).toUpperCase();
                    sessionStorage.setItem('orderId', orderId);

                    // Clear cart
                    clearCart();

                    showNotification('Order placed successfully!', 'success');

                    setTimeout(() => {
                        window.location.href = 'orderTracking.jsp';
                    }, 1000);
                }, 2000);
            }
        </script>
    </body>

    </html>