<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login - FoodExpress</title>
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
                    <li><a href="register.jsp" class="navbar-link">Register</a></li>
                </ul>
            </div>
        </nav>

        <!-- Login Form -->
        <div class="container"
            style="min-height: 100vh; display: flex; align-items: center; justify-content: center; padding-top: 100px;">
            <div class="card card-glass" style="max-width: 450px; width: 100%; animation: fadeInUp 0.6s ease;">
                <h2 class="text-center mb-3" style="color: white; font-size: 2rem;">Welcome Back!</h2>
                <p class="text-center mb-3" style="color: rgba(255,255,255,0.8);">Login to continue your food journey
                </p>

                <form id="loginForm" onsubmit="handleLogin(event)">
                    <div class="form-group">
                        <label class="form-label">Email Address</label>
                        <input type="email" name="email" class="form-input" placeholder="your@email.com" required>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Password</label>
                        <input type="password" name="password" class="form-input" placeholder="••••••••" required>
                    </div>

                    <div class="form-group" style="display: flex; justify-content: space-between; align-items: center;">
                        <label style="display: flex; align-items: center; gap: 0.5rem; color: white;">
                            <input type="checkbox" name="remember">
                            <span>Remember me</span>
                        </label>
                        <a href="#" style="color: var(--primary-orange); text-decoration: none;">Forgot Password?</a>
                    </div>

                    <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 1rem;">
                        Login
                    </button>

                    <p class="text-center mt-2" style="color: rgba(255,255,255,0.8);">
                        Don't have an account?
                        <a href="register.jsp"
                            style="color: var(--primary-orange); text-decoration: none; font-weight: 600;">Register
                            here</a>
                    </p>
                </form>

                <div style="margin-top: 2rem; padding-top: 2rem; border-top: 1px solid rgba(255,255,255,0.2);">
                    <p class="text-center mb-2" style="color: rgba(255,255,255,0.8);">Or continue with</p>
                    <div style="display: flex; gap: 1rem; justify-content: center;">
                        <button class="btn btn-secondary" style="flex: 1;">Google</button>
                        <button class="btn btn-secondary" style="flex: 1;">Facebook</button>
                    </div>
                </div>
            </div>
        </div>

        <script src="js/app.js"></script>
        <script>
            function handleLogin(event) {
                event.preventDefault();

                if (!validateForm('loginForm')) {
                    showNotification('Please fill in all fields', 'error');
                    return;
                }

                showLoading();

                // Simulate login process
                setTimeout(() => {
                    hideLoading();
                    showNotification('Login successful!', 'success');

                    // Store user session
                    sessionStorage.setItem('user', 'logged_in');

                    // Redirect to restaurants page
                    setTimeout(() => {
                        window.location.href = 'restaurants.jsp';
                    }, 1000);
                }, 1500);
            }
        </script>
    </body>

    </html>