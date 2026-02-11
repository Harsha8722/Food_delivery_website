<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Register - FoodExpress</title>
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
                    <li><a href="login.jsp" class="navbar-link">Login</a></li>
                </ul>
            </div>
        </nav>

        <!-- Register Form -->
        <div class="container"
            style="min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 120px 1rem 2rem;">
            <div class="card card-glass" style="max-width: 500px; width: 100%; animation: fadeInUp 0.6s ease;">
                <h2 class="text-center mb-2" style="color: white; font-size: 2rem;">Create Account</h2>
                <p class="text-center mb-3" style="color: rgba(255,255,255,0.8);">Join FoodExpress and start ordering
                </p>

                <form id="registerForm" onsubmit="handleRegister(event)">
                    <div class="grid grid-2" style="gap: 1rem;">
                        <div class="form-group">
                            <label class="form-label">First Name</label>
                            <input type="text" name="firstName" class="form-input" placeholder="John" required>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Last Name</label>
                            <input type="text" name="lastName" class="form-input" placeholder="Doe" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Email Address</label>
                        <input type="email" name="email" class="form-input" placeholder="your@email.com" required>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Phone Number</label>
                        <input type="tel" name="phone" class="form-input" placeholder="+1 (555) 000-0000" required>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Address</label>
                        <input type="text" name="address" class="form-input" placeholder="123 Main St, City" required>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Password</label>
                        <input type="password" name="password" class="form-input" placeholder="••••••••" required>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Confirm Password</label>
                        <input type="password" name="confirmPassword" class="form-input" placeholder="••••••••"
                            required>
                    </div>

                    <div class="form-group">
                        <label style="display: flex; align-items: start; gap: 0.5rem; color: white;">
                            <input type="checkbox" name="terms" required style="margin-top: 0.25rem;">
                            <span>I agree to the Terms & Conditions and Privacy Policy</span>
                        </label>
                    </div>

                    <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 1rem;">
                        Create Account
                    </button>

                    <p class="text-center mt-2" style="color: rgba(255,255,255,0.8);">
                        Already have an account?
                        <a href="login.jsp"
                            style="color: var(--primary-orange); text-decoration: none; font-weight: 600;">Login
                            here</a>
                    </p>
                </form>
            </div>
        </div>

        <script src="js/app.js"></script>
        <script>
            function handleRegister(event) {
                event.preventDefault();

                const form = event.target;
                const password = form.password.value;
                const confirmPassword = form.confirmPassword.value;

                if (!validateForm('registerForm')) {
                    showNotification('Please fill in all fields', 'error');
                    return;
                }

                if (password !== confirmPassword) {
                    showNotification('Passwords do not match!', 'error');
                    return;
                }

                if (password.length < 6) {
                    showNotification('Password must be at least 6 characters', 'error');
                    return;
                }

                showLoading();

                // Simulate registration process
                setTimeout(() => {
                    hideLoading();
                    showNotification('Registration successful!', 'success');

                    setTimeout(() => {
                        window.location.href = 'login.jsp';
                    }, 1000);
                }, 1500);
            }
        </script>
    </body>

    </html>