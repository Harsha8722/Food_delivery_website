<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - FoodExpress</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        /* Admin-specific styles */
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .admin-login-container {
            width: 100%;
            max-width: 450px;
            padding: 2rem;
        }

        .admin-card {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(20px);
            border-radius: 20px;
            padding: 3rem 2.5rem;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        .admin-header {
            text-align: center;
            margin-bottom: 2.5rem;
        }

        .admin-badge {
            display: inline-block;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 0.5rem 1.5rem;
            border-radius: 50px;
            font-size: 0.85rem;
            font-weight: 600;
            letter-spacing: 1px;
            text-transform: uppercase;
            margin-bottom: 1rem;
            box-shadow: 0 4px 15px rgba(118, 75, 162, 0.4);
        }

        .admin-header h2 {
            font-size: 2rem;
            margin-bottom: 0.5rem;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .admin-header p {
            color: rgba(255, 255, 255, 0.6);
            font-size: 0.95rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            color: rgba(255, 255, 255, 0.8);
            font-weight: 500;
            font-size: 0.95rem;
        }

        .form-group input {
            width: 100%;
            padding: 0.9rem 1.2rem;
            border: 2px solid rgba(255, 255, 255, 0.1);
            background: rgba(255, 255, 255, 0.05);
            border-radius: 12px;
            color: white;
            font-size: 1rem;
            transition: all 0.3s ease;
            box-sizing: border-box;
        }

        .form-group input:focus {
            outline: none;
            border-color: #667eea;
            background: rgba(255, 255, 255, 0.08);
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        .form-group input::placeholder {
            color: rgba(255, 255, 255, 0.4);
        }

        .btn-admin-login {
            width: 100%;
            padding: 1rem;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 1rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
        }

        .btn-admin-login:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.6);
        }

        .btn-admin-login:active {
            transform: translateY(-1px);
        }

        .alert {
            padding: 1rem;
            border-radius: 12px;
            margin-bottom: 1.5rem;
            font-size: 0.9rem;
            animation: slideDown 0.3s ease;
        }

        .alert-error {
            background: rgba(231, 76, 60, 0.15);
            border: 1px solid rgba(231, 76, 60, 0.3);
            color: #ff6b6b;
        }

        .alert-success {
            background: rgba(46, 204, 113, 0.15);
            border: 1px solid rgba(46, 204, 113, 0.3);
            color: #2ecc71;
        }

        .admin-footer {
            text-align: center;
            margin-top: 2rem;
            padding-top: 2rem;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }

        .admin-footer a {
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .admin-footer a:hover {
            color: #764ba2;
        }

        .security-notice {
            background: rgba(255, 193, 7, 0.1);
            border: 1px solid rgba(255, 193, 7, 0.3);
            border-radius: 12px;
            padding: 1rem;
            margin-top: 1.5rem;
            font-size: 0.85rem;
            color: rgba(255, 255, 255, 0.7);
            text-align: center;
        }

        .security-notice i {
            color: #ffc107;
            margin-right: 0.5rem;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Admin icon */
        .admin-icon {
            width: 80px;
            height: 80px;
            margin: 0 auto 1.5rem;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
        }

        @media (max-width: 768px) {
            .admin-login-container {
                padding: 1rem;
            }

            .admin-card {
                padding: 2rem 1.5rem;
            }

            .admin-header h2 {
                font-size: 1.6rem;
            }
        }
    </style>
</head>

<body>
    <div class="admin-login-container">
        <div class="admin-card">
            <div class="admin-header">
                <div class="admin-icon">🔐</div>
                <span class="admin-badge">Admin Portal</span>
                <h2>Administrator Login</h2>
                <p>Secure access to management dashboard</p>
            </div>

            <!-- Error/Success Messages -->
            <% if (request.getAttribute("error") !=null) { %>
                <div class="alert alert-error">
                    <strong>⚠️ Error:</strong>
                    <%= request.getAttribute("error") %>
                </div>
                <% } %>

                    <% if (request.getAttribute("success") !=null) { %>
                        <div class="alert alert-success">
                            <strong>✓ Success:</strong>
                            <%= request.getAttribute("success") %>
                        </div>
                        <% } %>

                            <!-- Admin Login Form -->
                            <form action="LoginServlet" method="post" id="adminLoginForm">
                                <input type="hidden" name="loginType" value="admin">

                                <div class="form-group">
                                    <label for="email">
                                        <span>📧</span> Admin Email Address
                                    </label>
                                    <input type="email" id="email" name="email" placeholder="admin@foodexpress.com"
                                        required autocomplete="email">
                                </div>

                                <div class="form-group">
                                    <label for="password">
                                        <span>🔑</span> Password
                                    </label>
                                    <input type="password" id="password" name="password"
                                        placeholder="Enter your secure password" required
                                        autocomplete="current-password">
                                </div>

                                <button type="submit" class="btn-admin-login">
                                    🚀 Access Dashboard
                                </button>
                            </form>

                            <div class="security-notice">
                                <i>🛡️</i>
                                <strong>Secure Connection:</strong> All admin sessions are encrypted and monitored
                            </div>

                            <div class="admin-footer">
                                <a href="index.jsp">← Back to Main Site</a>
                                <span style="color: rgba(255,255,255,0.3); margin: 0 1rem;">|</span>
                                <a href="login.jsp">Customer Login</a>
                            </div>
        </div>

        <!-- Copyright -->
        <div style="text-align: center; margin-top: 2rem; color: rgba(255,255,255,0.4); font-size: 0.85rem;">
            © 2024 FoodExpress Admin Portal • Authorized Access Only
        </div>
    </div>

    <script>
        // Form validation and enhancement
        document.getElementById('adminLoginForm').addEventListener('submit', function (e) {
            const email = document.getElementById('email').value;
            const password = document.getElementById('password').value;

            // Basic validation
            if (!email || !password) {
                e.preventDefault();
                alert('Please enter both email and password');
                return;
            }

            // Email format validation
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(email)) {
                e.preventDefault();
                alert('Please enter a valid email address');
                return;
            }

            // Show loading state
            const submitBtn = this.querySelector('button[type="submit"]');
            submitBtn.innerHTML = '⏳ Authenticating...';
            submitBtn.disabled = true;
        });

        // Auto-fill demo credentials (for testing only - remove in production)
        window.addEventListener('keydown', function (e) {
            // Press Alt+D to fill demo admin credentials
            if (e.altKey && e.key === 'd') {
                document.getElementById('email').value = 'admin@foodexpress.com';
                document.getElementById('password').value = 'admin123';
            }
        });

        // Add animation on load
        document.addEventListener('DOMContentLoaded', function () {
            document.querySelector('.admin-card').style.animation = 'fadeInUp 0.6s ease';
        });

        // Add fade-in animation
        const style = document.createElement('style');
        style.textContent = `
            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(30px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
        `;
        document.head.appendChild(style);
    </script>
</body>

</html>