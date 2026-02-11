<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Order Tracking - FoodExpress</title>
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
                    <li><a href="orderTracking.jsp" class="navbar-link active">Track Order</a></li>
                    <li><a href="login.jsp" class="navbar-link">Login</a></li>
                </ul>
            </div>
        </nav>

        <!-- Order Tracking Section -->
        <div class="container" style="padding-top: 120px; padding-bottom: 3rem;">
            <div style="max-width: 900px; margin: 0 auto;">
                <h1
                    style="color: white; font-size: 2.5rem; font-weight: 800; margin-bottom: 2rem; text-align: center; animation: fadeInUp 0.6s ease;">
                    Track Your Order
                </h1>

                <!-- Order Info Card -->
                <div class="card card-glass text-center mb-3" style="animation: fadeInUp 0.6s ease 0.2s backwards;">
                    <h3 style="color: white; margin-bottom: 0.5rem;">Order ID: <span
                            id="displayOrderId">ORD123456789</span></h3>
                    <p style="color: rgba(255,255,255,0.8);">Estimated delivery: 30-40 minutes</p>
                </div>

                <!-- Progress Tracker -->
                <div class="card card-glass" style="animation: fadeInUp 0.6s ease 0.4s backwards;">
                    <div class="progress-tracker">
                        <div class="progress-step active" id="step-0">
                            <div class="progress-icon">📝</div>
                            <span style="color: white; margin-top: 0.5rem; font-weight: 500;">Order Placed</span>
                        </div>

                        <div class="progress-step" id="step-1">
                            <div class="progress-icon">👨‍🍳</div>
                            <span style="color: white; margin-top: 0.5rem; font-weight: 500;">Preparing</span>
                        </div>

                        <div class="progress-step" id="step-2">
                            <div class="progress-icon">🚚</div>
                            <span style="color: white; margin-top: 0.5rem; font-weight: 500;">On the Way</span>
                        </div>

                        <div class="progress-step" id="step-3">
                            <div class="progress-icon">✅</div>
                            <span style="color: white; margin-top: 0.5rem; font-weight: 500;">Delivered</span>
                        </div>

                        <div class="progress-line">
                            <div class="progress-line-filled" style="width: 0%;"></div>
                        </div>
                    </div>

                    <!-- Current Status -->
                    <div
                        style="text-align: center; margin-top: 2rem; padding-top: 2rem; border-top: 1px solid rgba(255,255,255,0.2);">
                        <h3 style="color: white; margin-bottom: 0.5rem;" id="statusTitle">Order Confirmed!</h3>
                        <p style="color: rgba(255,255,255,0.8);" id="statusMessage">
                            Your order has been received and will be prepared shortly.
                        </p>
                    </div>
                </div>

                <!-- Delivery Details -->
                <div class="card mt-3" style="animation: fadeInUp 0.6s ease 0.6s backwards;">
                    <h3 style="margin-bottom: 1.5rem;">Delivery Details</h3>

                    <div class="d-flex gap-2 mb-2">
                        <div
                            style="width: 40px; height: 40px; background: var(--gradient-primary); border-radius: 50%; display: flex; align-items: center; justify-content: center; color: white;">
                            📍
                        </div>
                        <div>
                            <p style="font-weight: 600; margin-bottom: 0.25rem;">Delivery Address</p>
                            <p style="color: #666;">123 Main Street, Apt 4B, New York, NY 10001</p>
                        </div>
                    </div>

                    <div class="d-flex gap-2 mb-2">
                        <div
                            style="width: 40px; height: 40px; background: var(--gradient-primary); border-radius: 50%; display: flex; align-items: center; justify-content: center; color: white;">
                            🏪
                        </div>
                        <div>
                            <p style="font-weight: 600; margin-bottom: 0.25rem;">Restaurant</p>
                            <p style="color: #666;">The Tasty Bistro</p>
                        </div>
                    </div>

                    <div class="d-flex gap-2">
                        <div
                            style="width: 40px; height: 40px; background: var(--gradient-primary); border-radius: 50%; display: flex; align-items: center; justify-content: center; color: white;">
                            💵
                        </div>
                        <div>
                            <p style="font-weight: 600; margin-bottom: 0.25rem;">Total Amount</p>
                            <p style="color: var(--primary-orange); font-weight: 700; font-size: 1.2rem;">₹3,679</p>",
                            "StartLine">113
                        </div>
                    </div>
                </div>

                <!-- Actions -->
                <div style="display: flex; gap: 1rem; margin-top: 2rem; justify-content: center;">
                    <a href="restaurants.jsp" class="btn btn-secondary">Order Again</a>
                    <button class="btn btn-primary" onclick="simulateProgress()">Simulate Progress</button>
                </div>
            </div>
        </div>

        <script src="js/app.js"></script>
        <script>
            let currentStep = 0;
            let progressInterval;

            // Load order ID
            document.addEventListener('DOMContentLoaded', function () {
                const orderId = sessionStorage.getItem('orderId') || 'ORD' + Math.random().toString(36).substr(2, 9).toUpperCase();
                document.getElementById('displayOrderId').textContent = orderId;
            });

            function simulateProgress() {
                if (progressInterval) {
                    clearInterval(progressInterval);
                }

                currentStep = 0;
                updateOrderProgress(0);

                progressInterval = setInterval(() => {
                    currentStep++;
                    if (currentStep <= 3) {
                        updateOrderProgress(currentStep);
                        updateStatusMessage(currentStep);
                    } else {
                        clearInterval(progressInterval);
                    }
                }, 3000);
            }

            function updateStatusMessage(step) {
                const titles = [
                    'Order Confirmed!',
                    'Preparing Your Food!',
                    'Driver On the Way!',
                    'Order Delivered!'
                ];

                const messages = [
                    'Your order has been received and will be prepared shortly.',
                    'The restaurant is preparing your delicious meal with care.',
                    'Your food is on its way! The driver will arrive soon.',
                    'Enjoy your meal! Thank you for ordering with FoodExpress.'
                ];

                document.getElementById('statusTitle').textContent = titles[step];
                document.getElementById('statusMessage').textContent = messages[step];

                if (step === 3) {
                    showNotification('Your order has been delivered!', 'success');
                }
            }
        </script>
    </body>

    </html>