<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Restaurants - FoodExpress</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body class="page">
        <!-- Navbar -->
        <nav class="navbar">
            <div class="navbar-container">
                <a href="index.jsp" class="navbar-logo">🍕 FoodExpress</a>
                <ul class="navbar-menu">
                    <li><a href="index.jsp" class="navbar-link">Home</a></li>
                    <li><a href="restaurants.jsp" class="navbar-link active">Restaurants</a></li>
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

        <!-- Page Header -->
        <div style="padding: 120px 0 3rem; text-align: center;">
            <div class="container">
                <h1
                    style="color: white; font-size: 3rem; font-weight: 800; margin-bottom: 1rem; animation: fadeInUp 0.6s ease;">
                    Discover Restaurants
                </h1>
                <p
                    style="color: rgba(255,255,255,0.9); font-size: 1.2rem; animation: fadeInUp 0.6s ease 0.2s backwards;">
                    Browse through our curated selection of the best restaurants
                </p>

                <!-- Search Bar -->
                <div style="max-width: 600px; margin: 2rem auto; animation: fadeInUp 0.6s ease 0.4s backwards;">
                    <input type="text" id="searchBar" placeholder="Search restaurants, cuisines..." class="search-input"
                        onkeyup="searchRestaurants(this.value)" style="width: 100%;">
                </div>

                <!-- Filter Pills -->
                <div
                    style="display: flex; gap: 1rem; justify-content: center; flex-wrap: wrap; margin-top: 2rem; animation: fadeInUp 0.6s ease 0.6s backwards;">
                    <button class="btn btn-secondary" style="padding: 0.5rem 1.5rem;">All</button>
                    <button class="btn btn-secondary" style="padding: 0.5rem 1.5rem;">Italian</button>
                    <button class="btn btn-secondary" style="padding: 0.5rem 1.5rem;">Asian</button>
                    <button class="btn btn-secondary" style="padding: 0.5rem 1.5rem;">Mexican</button>
                    <button class="btn btn-secondary" style="padding: 0.5rem 1.5rem;">American</button>
                    <button class="btn btn-secondary" style="padding: 0.5rem 1.5rem;">Fast Food</button>
                </div>
            </div>
        </div>

        <!-- Restaurants Grid -->
        <section class="container" style="padding-bottom: 5rem;">
            <div class="grid grid-3" id="restaurantsGrid">
                <!-- Restaurant 1 -->
                <div class="restaurant-card" onclick="window.location.href='menu.jsp'">
                    <img src="images/restaurant1.jpg" alt="Restaurant" class="restaurant-image"
                        onerror="this.src='https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=400'">
                    <div class="restaurant-info">
                        <h3>The Tasty Bistro</h3>
                        <p class="cuisine" style="color: #666; margin: 0.5rem 0;">Italian • Pizza • Pasta</p>
                        <div class="d-flex justify-between align-center" style="margin-top: 1rem;">
                            <span style="color: var(--primary-orange); font-weight: 600;">⭐ 4.5 (250+)</span>
                            <span style="color: #999;">30-40 min</span>
                        </div>
                        <div style="margin-top: 0.5rem; padding-top: 0.5rem; border-top: 1px solid #eee;">
                            <span style="color: #666; font-size: 0.9rem;">Free delivery • ₹999 minimum</span>
                        </div>
                    </div>
                </div>

                <!-- Restaurant 2 -->
                <div class="restaurant-card" onclick="window.location.href='menu.jsp'">
                    <img src="images/restaurant2.jpg" alt="Restaurant" class="restaurant-image"
                        onerror="this.src='https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=400'">
                    <div class="restaurant-info">
                        <h3>Burger Palace</h3>
                        <p class="cuisine" style="color: #666; margin: 0.5rem 0;">American • Burgers • Fries</p>
                        <div class="d-flex justify-between align-center" style="margin-top: 1rem;">
                            <span style="color: var(--primary-orange); font-weight: 600;">⭐ 4.8 (500+)</span>
                            <span style="color: #999;">20-30 min</span>
                        </div>
                        <div style="margin-top: 0.5rem; padding-top: 0.5rem; border-top: 1px solid #eee;">
                            <span style="color: #666; font-size: 0.9rem;">Free delivery • ₹699 minimum</span>
                        </div>
                    </div>
                </div>

                <!-- Restaurant 3 -->
                <div class="restaurant-card" onclick="window.location.href='menu.jsp'">
                    <img src="images/restaurant3.jpg" alt="Restaurant" class="restaurant-image"
                        onerror="this.src='https://images.unsplash.com/photo-1514933651103-005eec06c04b?w=400'">
                    <div class="restaurant-info">
                        <h3>Sushi Master</h3>
                        <p class="cuisine" style="color: #666; margin: 0.5rem 0;">Japanese • Sushi • Asian</p>
                        <div class="d-flex justify-between align-center" style="margin-top: 1rem;">
                            <span style="color: var(--primary-orange); font-weight: 600;">⭐ 4.7 (180+)</span>
                            <span style="color: #999;">25-35 min</span>
                        </div>
                        <div style="margin-top: 0.5rem; padding-top: 0.5rem; border-top: 1px solid #eee;">
                            <span style="color: #666; font-size: 0.9rem;">Free delivery • ₹1,499 minimum</span>
                        </div>
                    </div>
                </div>

                <!-- Restaurant 4 -->
                <div class="restaurant-card" onclick="window.location.href='menu.jsp'">
                    <img src="images/restaurant4.jpg" alt="Restaurant" class="restaurant-image"
                        onerror="this.src='https://images.unsplash.com/photo-1552566626-52f8b828add9?w=400'">
                    <div class="restaurant-info">
                        <h3>Taco Fiesta</h3>
                        <p class="cuisine" style="color: #666; margin: 0.5rem 0;">Mexican • Tacos • Burritos</p>
                        <div class="d-flex justify-between align-center" style="margin-top: 1rem;">
                            <span style="color: var(--primary-orange); font-weight: 600;">⭐ 4.6 (320+)</span>
                            <span style="color: #999;">15-25 min</span>
                        </div>
                        <div style="margin-top: 0.5rem; padding-top: 0.5rem; border-top: 1px solid #eee;">
                            <span style="color: #666; font-size: 0.9rem;">Free delivery • ₹899 minimum</span>
                        </div>
                    </div>
                </div>

                <!-- Restaurant 5 -->
                <div class="restaurant-card" onclick="window.location.href='menu.jsp'">
                    <img src="images/restaurant5.jpg" alt="Restaurant" class="restaurant-image"
                        onerror="this.src='https://images.unsplash.com/photo-1559339352-11d035aa65de?w=400'">
                    <div class="restaurant-info">
                        <h3>Noodle House</h3>
                        <p class="cuisine" style="color: #666; margin: 0.5rem 0;">Chinese • Noodles • Asian</p>
                        <div class="d-flex justify-between align-center" style="margin-top: 1rem;">
                            <span style="color: var(--primary-orange); font-weight: 600;">⭐ 4.4 (150+)</span>
                            <span style="color: #999;">20-30 min</span>
                        </div>
                        <div style="margin-top: 0.5rem; padding-top: 0.5rem; border-top: 1px solid #eee;">
                            <span style="color: #666; font-size: 0.9rem;">Free delivery • ₹999 minimum</span>
                        </div>
                    </div>
                </div>

                <!-- Restaurant 6 -->
                <div class="restaurant-card" onclick="window.location.href='menu.jsp'">
                    <img src="images/restaurant6.jpg" alt="Restaurant" class="restaurant-image"
                        onerror="this.src='https://images.unsplash.com/photo-1533777857889-4be7c70b33f7?w=400'">
                    <div class="restaurant-info">
                        <h3>BBQ Heaven</h3>
                        <p class="cuisine" style="color: #666; margin: 0.5rem 0;">BBQ • Grill • American</p>
                        <div class="d-flex justify-between align-center" style="margin-top: 1rem;">
                            <span style="color: var(--primary-orange); font-weight: 600;">⭐ 4.9 (400+)</span>
                            <span style="color: #999;">30-45 min</span>
                        </div>
                        <div style="margin-top: 0.5rem; padding-top: 0.5rem; border-top: 1px solid #eee;">
                            <span style="color: #666; font-size: 0.9rem;">Free delivery • ₹1,999 minimum</span>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Cart Sidebar -->
        <div class="cart-overlay" onclick="toggleCart()"></div>
        <div class="cart-sidebar">
            <div class="d-flex justify-between align-center mb-2">
                <h2>Your Cart</h2>
                <button onclick="toggleCart()"
                    style="border: none; background: none; font-size: 1.5rem; cursor: pointer;">×</button>
            </div>

            <div class="cart-items-container"></div>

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

        <script src="js/app.js"></script>
    </body>

    </html>