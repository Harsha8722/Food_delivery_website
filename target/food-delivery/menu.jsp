<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Menu - FoodExpress</title>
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
                    <li><a href="menu.jsp" class="navbar-link active">Menu</a></li>
                    <li><a href="orderTracking.jsp" class="navbar-link">Track Order</a></li>
                    <li><a href="login.jsp" class="navbar-link">Login</a></li>
                    <li class="cart-badge">
                        <a href="javascript:toggleCart()" class="navbar-link">🛒 Cart</a>
                        <span class="cart-badge-count" style="display: none;">0</span>
                    </li>
                </ul>
            </div>
        </nav>

        <!-- Restaurant Header -->
        <div class="container" style="padding-top: 120px; padding-bottom: 2rem;">
            <div class="card" style="animation: fadeInUp 0.6s ease;">
                <div class="d-flex gap-2" style="align-items: start;">
                    <img src="images/restaurant1.jpg" alt="Restaurant"
                        onerror="this.src='https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=400'"
                        style="width: 120px; height: 120px; object-fit: cover; border-radius: var(--radius-md);">
                    <div style="flex: 1;">
                        <h1 style="font-size: 2rem; margin-bottom: 0.5rem;">The Tasty Bistro</h1>
                        <p style="color: #666; margin-bottom: 0.5rem;">Italian • Pizza • Pasta</p>
                        <div class="d-flex gap-2" style="flex-wrap: wrap;">
                            <span style="color: var(--primary-orange); font-weight: 600;">⭐ 4.5 (250+)</span>
                            <span style="color: #999;">• 30-40 min</span>
                            <span style="color: #999;">• Free delivery</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Menu Section -->
        <section class="container" style="padding-bottom: 5rem;">
            <!-- Category: Popular Items -->
            <div style="margin-bottom: 3rem;">
                <h2 style="color: white; font-size: 1.8rem; font-weight: 700; margin-bottom: 1.5rem;">🔥 Popular Items
                </h2>
                <div class="grid grid-3">
                    <div class="card">
                        <img src="images/food1.jpg" alt="Food"
                            onerror="this.src='https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400'"
                            style="width: 100%; height: 200px; object-fit: cover; border-radius: var(--radius-md); margin-bottom: 1rem;">
                        <h3>Margherita Pizza</h3>
                        <p style="color: #666; margin: 0.5rem 0; font-size: 0.9rem;">Fresh mozzarella, tomato sauce,
                            basil</p>
                        <div class="d-flex justify-between align-center" style="margin-top: 1rem;">
                            <span style="color: var(--primary-orange); font-size: 1.5rem; font-weight: 700;">₹999</span>
                            <button class="btn btn-primary" style="padding: 0.5rem 1.5rem;"
                                onclick="addToCart({id: 'food1', name: 'Margherita Pizza', price: 12.99, image: 'images/food1.jpg'})">
                                Add to Cart
                            </button>
                        </div>
                    </div>

                    <div class="card">
                        <img src="images/food2.jpg" alt="Food"
                            onerror="this.src='https://images.unsplash.com/photo-1551183053-bf91a1d81141?w=400'"
                            style="width: 100%; height: 200px; object-fit: cover; border-radius: var(--radius-md); margin-bottom: 1rem;">
                        <h3>Spaghetti Carbonara</h3>
                        <p style="color: #666; margin: 0.5rem 0; font-size: 0.9rem;">Creamy sauce with bacon and
                            parmesan</p>
                        <div class="d-flex justify-between align-center" style="margin-top: 1rem;">
                            <span
                                style="color: var(--primary-orange); font-size: 1.5rem; font-weight: 700;">₹1,199</span>
                            <button class="btn btn-primary" style="padding: 0.5rem 1.5rem;"
                                onclick="addToCart({id: 'food2', name: 'Spaghetti Carbonara', price: 14.99, image: 'images/food2.jpg'})">
                                Add to Cart
                            </button>
                        </div>
                    </div>

                    <div class="card">
                        <img src="images/food3.jpg" alt="Food"
                            onerror="this.src='https://images.unsplash.com/photo-1571997478779-2adcbbe9ab2f?w=400'"
                            style="width: 100%; height: 200px; object-fit: cover; border-radius: var(--radius-md); margin-bottom: 1rem;">
                        <h3>Caesar Salad</h3>
                        <p style="color: #666; margin: 0.5rem 0; font-size: 0.9rem;">Romaine lettuce, croutons, parmesan
                        </p>
                        <div class="d-flex justify-between align-center" style="margin-top: 1rem;">
                            <span style="color: var(--primary-orange); font-size: 1.5rem; font-weight: 700;">₹799</span>
                            <button class="btn btn-primary" style="padding: 0.5rem 1.5rem;"
                                onclick="addToCart({id: 'food3', name: 'Caesar Salad', price: 9.99, image: 'images/food3.jpg'})">
                                Add to Cart
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Category: Main Dishes -->
            <div style="margin-bottom: 3rem;">
                <h2 style="color: white; font-size: 1.8rem; font-weight: 700; margin-bottom: 1.5rem;">🍝 Main Dishes
                </h2>
                <div class="grid grid-3">
                    <div class="card">
                        <img src="images/food4.jpg" alt="Food"
                            onerror="this.src='https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=400'"
                            style="width: 100%; height: 200px; object-fit: cover; border-radius: var(--radius-md); margin-bottom: 1rem;">
                        <h3>Chicken Alfredo</h3>
                        <p style="color: #666; margin: 0.5rem 0; font-size: 0.9rem;">Grilled chicken with creamy alfredo
                            sauce</p>
                        <div class="d-flex justify-between align-center" style="margin-top: 1rem;">
                            <span
                                style="color: var(--primary-orange); font-size: 1.5rem; font-weight: 700;">₹1,349</span>
                            <button class="btn btn-primary" style="padding: 0.5rem 1.5rem;"
                                onclick="addToCart({id: 'food4', name: 'Chicken Alfredo', price: 16.99, image: 'images/food4.jpg'})">
                                Add to Cart
                            </button>
                        </div>
                    </div>

                    <div class="card">
                        <img src="images/food5.jpg" alt="Food"
                            onerror="this.src='https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=400'"
                            style="width: 100%; height: 200px; object-fit: cover; border-radius: var(--radius-md); margin-bottom: 1rem;">
                        <h3>Lasagna</h3>
                        <p style="color: #666; margin: 0.5rem 0; font-size: 0.9rem;">Layered pasta with meat and cheese
                        </p>
                        <div class="d-flex justify-between align-center" style="margin-top: 1rem;">
                            <span
                                style="color: var(--primary-orange); font-size: 1.5rem; font-weight: 700;">₹1,279</span>
                            <button class="btn btn-primary" style="padding: 0.5rem 1.5rem;"
                                onclick="addToCart({id: 'food5', name: 'Lasagna', price: 15.99, image: 'images/food5.jpg'})">
                                Add to Cart
                            </button>
                        </div>
                    </div>

                    <div class="card">
                        <img src="images/food6.jpg" alt="Food"
                            onerror="this.src='https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=400'"
                            style="width: 100%; height: 200px; object-fit: cover; border-radius: var(--radius-md); margin-bottom: 1rem;">
                        <h3>Pesto Pasta</h3>
                        <p style="color: #666; margin: 0.5rem 0; font-size: 0.9rem;">Penne with fresh basil pesto sauce
                        </p>
                        <div class="d-flex justify-between align-center" style="margin-top: 1rem;">
                            <span
                                style="color: var(--primary-orange); font-size: 1.5rem; font-weight: 700;">₹1,119</span>
                            <button class="btn btn-primary" style="padding: 0.5rem 1.5rem;"
                                onclick="addToCart({id: 'food6', name: 'Pesto Pasta', price: 13.99, image: 'images/food6.jpg'})">
                                Add to Cart
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Category: Desserts -->
            <div>
                <h2 style="color: white; font-size: 1.8rem; font-weight: 700; margin-bottom: 1.5rem;">🍰 Desserts</h2>
                <div class="grid grid-4">
                    <div class="card">
                        <img src="images/dessert1.jpg" alt="Dessert"
                            onerror="this.src='https://images.unsplash.com/photo-1586985289688-ca3cf47d3e6e?w=400'"
                            style="width: 100%; height: 150px; object-fit: cover; border-radius: var(--radius-md); margin-bottom: 0.75rem;">
                        <h4>Tiramisu</h4>
                        <div class="d-flex justify-between align-center" style="margin-top: 0.75rem;">
                            <span style="color: var(--primary-orange); font-size: 1.2rem; font-weight: 700;">₹639</span>
                            <button class="btn btn-primary" style="padding: 0.4rem 1rem; font-size: 0.9rem;"
                                onclick="addToCart({id: 'dessert1', name: 'Tiramisu', price: 7.99})">
                                Add
                            </button>
                        </div>
                    </div>

                    <div class="card">
                        <img src="images/dessert2.jpg" alt="Dessert"
                            onerror="this.src='https://images.unsplash.com/photo-1551024506-0bccd828d307?w=400'"
                            style="width: 100%; height: 150px; object-fit: cover; border-radius: var(--radius-md); margin-bottom: 0.75rem;">
                        <h4>Panna Cotta</h4>
                        <div class="d-flex justify-between align-center" style="margin-top: 0.75rem;">
                            <span style="color: var(--primary-orange); font-size: 1.2rem; font-weight: 700;">₹559</span>
                            <button class="btn btn-primary" style="padding: 0.4rem 1rem; font-size: 0.9rem;"
                                onclick="addToCart({id: 'dessert2', name: 'Panna Cotta', price: 6.99})">
                                Add
                            </button>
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