<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>FoodExpress - Your Favorite Food Delivered</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>
        <!-- Glassmorphism Navbar -->
        <nav class="navbar">
            <div class="navbar-container">
                <a href="index.jsp" class="navbar-logo">🍕 FoodExpress</a>
                <ul class="navbar-menu">
                    <li><a href="index.jsp" class="navbar-link active">Home</a></li>
                    <li><a href="restaurants.jsp" class="navbar-link">Restaurants</a></li>
                    <li><a href="menu.jsp" class="navbar-link">Menu</a></li>
                    <li><a href="orderTracking.jsp" class="navbar-link">Track Order</a></li>
                    <li><a href="login.jsp" class="navbar-link">Login</a></li>
                    <li class="cart-badge">
                        <a href="javascript:toggleCart()" class="navbar-link">🛒 Cart</a>
                        <span class="cart-badge-count" style="display: none;">0</span>
                    </li>
                </ul>
            </div>
        </nav>

        <!-- Hero Section with Fade-in Animation -->
        <section class="hero">
            <div class="hero-content">
                <h1 class="hero-title">Delicious Food<br>Delivered to Your Door</h1>
                <p class="hero-subtitle">Order from your favorite restaurants and get it delivered in minutes</p>

                <div class="hero-search">
                    <input type="text" placeholder="Enter your delivery address..." class="search-input">
                    <button class="btn btn-primary">Find Food</button>
                </div>

                <div style="margin-top: 3rem; display: flex; gap: 1rem; justify-content: center; flex-wrap: wrap;">
                    <a href="restaurants.jsp" class="btn btn-primary">Browse Restaurants</a>
                    <a href="menu.jsp" class="btn btn-secondary">View Menu</a>
                </div>
            </div>
        </section>

        <!-- Features Section -->
        <section class="container" style="margin-top: 5rem; padding-bottom: 5rem;">
            <h2 class="text-center text- mb-3" style="color: white; font-size: 2.5rem; font-weight: 700;">Why Choose
                FoodExpress?</h2>

            <div class="grid grid-3" style="margin-top: 3rem;">
                <div class="card card-glass text-center" style="animation: fadeInUp 1s ease 0.2s backwards;">
                    <div style="font-size: 3rem; margin-bottom: 1rem;">⚡</div>
                    <h3 style="margin-bottom: 1rem;">Fast Delivery</h3>
                    <p>Get your food delivered in 30 minutes or less</p>
                </div>

                <div class="card card-glass text-center" style="animation: fadeInUp 1s ease 0.4s backwards;">
                    <div style="font-size: 3rem; margin-bottom: 1rem;">🍽️</div>
                    <h3 style="margin-bottom: 1rem;">Wide Selection</h3>
                    <p>Choose from hundreds of restaurants and cuisines</p>
                </div>

                <div class="card card-glass text-center" style="animation: fadeInUp 1s ease 0.6s backwards;">
                    <div style="font-size: 3rem; margin-bottom: 1rem;">💳</div>
                    <h3 style="margin-bottom: 1rem;">Easy Payment</h3>
                    <p>Multiple payment options for your convenience</p>
                </div>
            </div>
        </section>

        <!-- Popular Restaurants Preview -->
        <section class="container" style="padding-bottom: 5rem;">
            <div class="d-flex justify-between align-center mb-3">
                <h2 style="color: white; font-size: 2rem; font-weight: 700;">Popular Restaurants</h2>
                <a href="restaurants.jsp" class="btn btn-secondary">View All</a>
            </div>

            <div class="grid grid-4">
                <div class="restaurant-card">
                    <img src="images/restaurant1.jpg" alt="Restaurant" class="restaurant-image"
                        onerror="this.src='https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=400'">
                    <div class="restaurant-info">
                        <h3>The Tasty Bistro</h3>
                        <p class="cuisine" style="color: #666; margin: 0.5rem 0;">Italian • Pizza • Pasta</p>
                        <div class="d-flex justify-between align-center">
                            <span style="color: var(--primary-orange); font-weight: 600;">⭐ 4.5</span>
                            <span style="color: #999;">30-40 min</span>
                        </div>
                    </div>
                </div>

                <div class="restaurant-card">
                    <img src="images/restaurant2.jpg" alt="Restaurant" class="restaurant-image"
                        onerror="this.src='https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=400'">
                    <div class="restaurant-info">
                        <h3>Burger Palace</h3>
                        <p class="cuisine" style="color: #666; margin: 0.5rem 0;">American • Burgers • Fries</p>
                        <div class="d-flex justify-between align-center">
                            <span style="color: var(--primary-orange); font-weight: 600;">⭐ 4.8</span>
                            <span style="color: #999;">20-30 min</span>
                        </div>
                    </div>
                </div>

                <div class="restaurant-card">
                    <img src="images/restaurant3.jpg" alt="Restaurant" class="restaurant-image"
                        onerror="this.src='https://images.unsplash.com/photo-1514933651103-005eec06c04b?w=400'">
                    <div class="restaurant-info">
                        <h3>Sushi Master</h3>
                        <p class="cuisine" style="color: #666; margin: 0.5rem 0;">Japanese • Sushi • Asian</p>
                        <div class="d-flex justify-between align-center">
                            <span style="color: var(--primary-orange); font-weight: 600;">⭐ 4.7</span>
                            <span style="color: #999;">25-35 min</span>
                        </div>
                    </div>
                </div>

                <div class="restaurant-card">
                    <img src="images/restaurant4.jpg" alt="Restaurant" class="restaurant-image"
                        onerror="this.src='https://images.unsplash.com/photo-1552566626-52f8b828add9?w=400'">
                    <div class="restaurant-info">
                        <h3>Taco Fiesta</h3>
                        <p class="cuisine" style="color: #666; margin: 0.5rem 0;">Mexican • Tacos • Burritos</p>
                        <div class="d-flex justify-between align-center">
                            <span style="color: var(--primary-orange); font-weight: 600;">⭐ 4.6</span>
                            <span style="color: #999;">15-25 min</span>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Cart Sidebar -->
        <div class="cart-overlay" onclick="toggleCart()"></div>
        <div class="cart-sidebar">
            <!-- User Profile Section -->
            <div id="userProfileSection"
                style="display: none; padding: 1rem; background: linear-gradient(135deg, rgba(255, 107, 53, 0.1) 0%, rgba(255, 107, 53, 0.05) 100%); border-radius: 12px; margin-bottom: 1.5rem; border: 1px solid rgba(255, 107, 53, 0.2);">
                <div style="display: flex; align-items: center; gap: 1rem;">
                    <div
                        style="width: 50px; height: 50px; background: linear-gradient(135deg, #ff6b35 0%, #f7931e 100%); border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 1.5rem; font-weight: 700; color: white; box-shadow: 0 4px 12px rgba(255, 107, 53, 0.3);">
                        <span id="userInitial">U</span>
                    </div>
                    <div style="flex: 1;">
                        <h4 style="margin: 0; font-size: 1rem; color: #333;" id="userName">Guest User</h4>
                        <p style="margin: 0; font-size: 0.85rem; color: #666;" id="userEmail">Not logged in</p>
                    </div>
                </div>
                <button onclick="signOut()" class="btn btn-secondary"
                    style="width: 100%; margin-top: 1rem; padding: 0.6rem; font-size: 0.9rem; background: rgba(231, 76, 60, 0.1); color: #e74c3c; border: 1px solid rgba(231, 76, 60, 0.3);">
                    🚪 Sign Out
                </button>
            </div>

            <!-- Login Prompt (shown when not logged in) -->
            <div id="loginPromptSection"
                style="padding: 1rem; background: rgba(255, 255, 255, 0.05); border-radius: 12px; margin-bottom: 1.5rem; text-align: center; border: 1px dashed rgba(255, 255, 255, 0.2);">
                <p style="margin: 0 0 1rem 0; color: #666; font-size: 0.9rem;">👤 Login to save your orders</p>
                <a href="login.jsp" class="btn btn-primary" style="width: 100%; padding: 0.6rem; font-size: 0.9rem;">
                    Login / Sign Up
                </a>
            </div>

            <div class="d-flex justify-between align-center mb-2">
                <h2>Your Cart</h2>
                <button onclick="toggleCart()"
                    style="border: none; background: none; font-size: 1.5rem; cursor: pointer;">×</button>
            </div>

            <div class="cart-items-container">
                <!-- Cart items will be rendered here by JavaScript -->
            </div>

            <div style="margin-top: 2rem; padding-top: 1rem; border-top: 2px solid #eee;">
                <div class="d-flex justify-between align-center mb-2">
                    <span style="font-size: 1.2rem; font-weight: 600;">Total:</span>
                    <span class="cart-total"
                        style="font-size: 1.5rem; font-weight: 700; color: var(--primary-orange);">₹0</span>
                </div>
                <a href="checkout.jsp" class="btn btn-primary" style="width: 100%; margin-top: 1rem;">Proceed to
                    Checkout</a>
            </div>
        </div>

        <!-- Footer -->
        <footer style="background: rgba(0,0,0,0.3); color: white; padding: 2rem; text-align: center;">
            <p>&copy; 2026 FoodExpress. All rights reserved.</p>
            <p style="margin-top: 0.5rem;">Made with ❤️ for food lovers</p>
        </footer>

        <script src="js/app.js"></script>
    </body>

    </html>