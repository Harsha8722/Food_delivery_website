<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Dashboard - FoodExpress</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body class="page">
        <!-- Navbar -->
        <nav class="navbar">
            <div class="navbar-container">
                <a href="index.jsp" class="navbar-logo">🍕 FoodExpress Admin</a>
                <ul class="navbar-menu">
                    <li><a href="admin.jsp" class="navbar-link active">Dashboard</a></li>
                    <li><a href="index.jsp" class="navbar-link">View Site</a></li>
                    <li><a href="login.jsp" class="navbar-link">Logout</a></li>
                </ul>
            </div>
        </nav>

        <!-- Dashboard Content -->
        <div class="container" style="padding-top: 120px; padding-bottom: 3rem;">
            <h1
                style="color: white; font-size: 2.5rem; font-weight: 800; margin-bottom: 2rem; animation: fadeInUp 0.6s ease;">
                Admin Dashboard
            </h1>

            <!-- Stats Cards -->
            <div class="grid grid-4 mb-3">
                <div class="card text-center" style="animation: fadeInUp 0.6s ease 0.1s backwards;">
                    <div style="font-size: 2.5rem; margin-bottom: 0.5rem;">📦</div>
                    <h3 style="font-size: 2rem; color: var(--primary-orange); margin-bottom: 0.25rem;">248</h3>
                    <p style="color: #666; font-weight: 500;">Total Orders Today</p>
                </div>

                <div class="card text-center" style="animation: fadeInUp 0.6s ease 0.2s backwards;">
                    <div style="font-size: 2.5rem; margin-bottom: 0.5rem;">💰</div>
                    <h3 style="font-size: 2rem; color: var(--success-green); margin-bottom: 0.25rem;">₹9,96,000</h3>
                    <p style="color: #666; font-weight: 500;">Revenue Today</p>
                </div>

                <div class="card text-center" style="animation: fadeInUp 0.6s ease 0.3s backwards;">
                    <div style="font-size: 2.5rem; margin-bottom: 0.5rem;">👥</div>
                    <h3 style="font-size: 2rem; color: var(--primary-orange); margin-bottom: 0.25rem;">1,248</h3>
                    <p style="color: #666; font-weight: 500;">Active Users</p>
                </div>

                <div class="card text-center" style="animation: fadeInUp 0.6s ease 0.4s backwards;">
                    <div style="font-size: 2.5rem; margin-bottom: 0.5rem;">🏪</div>
                    <h3 style="font-size: 2rem; color: var(--success-green); margin-bottom: 0.25rem;">42</h3>
                    <p style="color: #666; font-weight: 500;">Partner Restaurants</p>
                </div>
            </div>

            <!-- Recent Orders & Top Restaurants -->
            <div class="grid grid-2" style="gap: 2rem; align-items: start;">
                <!-- Recent Orders -->
                <div class="card" style="animation: fadeInUp 0.6s ease 0.5s backwards;">
                    <div class="d-flex justify-between align-center mb-2">
                        <h2>Recent Orders</h2>
                        <span class="btn btn-secondary" style="padding: 0.5rem 1rem; cursor: pointer;">View All</span>
                    </div>

                    <div style="overflow-x: auto;">
                        <table style="width: 100%; border-collapse: collapse;">
                            <thead>
                                <tr style="border-bottom: 2px solid #eee;">
                                    <th style="padding: 1rem; text-align: left; color: #666; font-weight: 600;">Order ID
                                    </th>
                                    <th style="padding: 1rem; text-align: left; color: #666; font-weight: 600;">Customer
                                    </th>
                                    <th style="padding: 1rem; text-align: left; color: #666; font-weight: 600;">Status
                                    </th>
                                    <th style="padding: 1rem; text-align: left; color: #666; font-weight: 600;">Amount
                                    </th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr style="border-bottom: 1px solid #f0f0f0;">
                                    <td style="padding: 1rem;">#ORD12345</td>
                                    <td style="padding: 1rem;">John Doe</td>
                                    <td style="padding: 1rem;">
                                        <span
                                            style="background: #e8f5e9; color: #2e7d32; padding: 0.25rem 0.75rem; border-radius: 999px; font-size: 0.85rem; font-weight: 600;">
                                            Delivered
                                        </span>
                                    </td>
                                    <td style="padding: 1rem; font-weight: 600;">₹3,679</td>
                                </tr>
                                <tr style="border-bottom: 1px solid #f0f0f0;">
                                    <td style="padding: 1rem;">#ORD12346</td>
                                    <td style="padding: 1rem;">Jane Smith</td>
                                    <td style="padding: 1rem;">
                                        <span
                                            style="background: #fff3e0; color: #e65100; padding: 0.25rem 0.75rem; border-radius: 999px; font-size: 0.85rem; font-weight: 600;">
                                            Preparing
                                        </span>
                                    </td>
                                    <td style="padding: 1rem; font-weight: 600;">₹2,600</td>
                                </tr>
                                <tr style="border-bottom: 1px solid #f0f0f0;">
                                    <td style="padding: 1rem;">#ORD12347</td>
                                    <td style="padding: 1rem;">Mike Johnson</td>
                                    <td style="padding: 1rem;">
                                        <span
                                            style="background: #e3f2fd; color: #1565c0; padding: 0.25rem 0.75rem; border-radius: 999px; font-size: 0.85rem; font-weight: 600;">
                                            On the Way
                                        </span>
                                    </td>
                                    <td style="padding: 1rem; font-weight: 600;">₹2,300</td>
                                </tr>
                                <tr style="border-bottom: 1px solid #f0f0f0;">
                                    <td style="padding: 1rem;">#ORD12348</td>
                                    <td style="padding: 1rem;">Sarah Williams</td>
                                    <td style="padding: 1rem;">
                                        <span
                                            style="background: #fce4ec; color: #c2185b; padding: 0.25rem 0.75rem; border-radius: 999px; font-size: 0.85rem; font-weight: 600;">
                                            Pending
                                        </span>
                                    </td>
                                    <td style="padding: 1rem; font-weight: 600;">₹4,176</td>
                                </tr>
                                <tr>
                                    <td style="padding: 1rem;">#ORD12349</td>
                                    <td style="padding: 1rem;">Bob Brown</td>
                                    <td style="padding: 1rem;">
                                        <span
                                            style="background: #e8f5e9; color: #2e7d32; padding: 0.25rem 0.75rem; border-radius: 999px; font-size: 0.85rem; font-weight: 600;">
                                            Delivered
                                        </span>
                                    </td>
                                    <td style="padding: 1rem; font-weight: 600;">₹3,112</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Top Restaurants -->
                <div class="card" style="animation: fadeInUp 0.6s ease 0.6s backwards;">
                    <h2 style="margin-bottom: 1.5rem;">Top Performing Restaurants</h2>

                    <div style="display: flex; flex-direction: column; gap: 1rem;">
                        <div class="d-flex gap-1 align-center"
                            style="padding: 1rem; background: #f8f9fa; border-radius: var(--radius-md);">
                            <div
                                style="width: 50px; height: 50px; background: var(--gradient-primary); border-radius: var(--radius-md); display: flex; align-items: center; justify-content: center; color: white; font-size: 1.5rem;">
                                🍕
                            </div>
                            <div style="flex: 1;">
                                <h4 style="margin-bottom: 0.25rem;">The Tasty Bistro</h4>
                                <p style="color: #666; font-size: 0.9rem; margin: 0;">128 orders • ₹4,19,200</p>
                            </div>
                            <div style="text-align: right;">
                                <div style="color: var(--success-green); font-weight: 700;">⭐ 4.8</div>
                            </div>
                        </div>

                        <div class="d-flex gap-1 align-center"
                            style="padding: 1rem; background: #f8f9fa; border-radius: var(--radius-md);">
                            <div
                                style="width: 50px; height: 50px; background: var(--gradient-primary); border-radius: var(--radius-md); display: flex; align-items: center; justify-content: center; color: white; font-size: 1.5rem;">
                                🍔
                            </div>
                            <div style="flex: 1;">
                                <h4 style="margin-bottom: 0.25rem;">Burger Palace</h4>
                                <p style="color: #666; font-size: 0.9rem; margin: 0;">95 orders • ₹3,08,000</p>
                            </div>
                            <div style="text-align: right;">
                                <div style="color: var(--success-green); font-weight: 700;">⭐ 4.9</div>
                            </div>
                        </div>

                        <div class="d-flex gap-1 align-center"
                            style="padding: 1rem; background: #f8f9fa; border-radius: var(--radius-md);">
                            <div
                                style="width: 50px; height: 50px; background: var(--gradient-primary); border-radius: var(--radius-md); display: flex; align-items: center; justify-content: center; color: white; font-size: 1.5rem;">
                                🍣
                            </div>
                            <div style="flex: 1;">
                                <h4 style="margin-bottom: 0.25rem;">Sushi Master</h4>
                                <p style="color: #666; font-size: 0.9rem; margin: 0;">82 orders • ₹3,29,600</p>
                            </div>
                            <div style="text-align: right;">
                                <div style="color: var(--success-green); font-weight: 700;">⭐ 4.7</div>
                            </div>
                        </div>

                        <div class="d-flex gap-1 align-center"
                            style="padding: 1rem; background: #f8f9fa; border-radius: var(--radius-md);">
                            <div
                                style="width: 50px; height: 50px; background: var(--gradient-primary); border-radius: var(--radius-md); display: flex; align-items: center; justify-content: center; color: white; font-size: 1.5rem;">
                                🌮
                            </div>
                            <div style="flex: 1;">
                                <h4 style="margin-bottom: 0.25rem;">Taco Fiesta</h4>
                                <p style="color: #666; font-size: 0.9rem; margin: 0;">74 orders • ₹2,36,800</p>
                            </div>
                            <div style="text-align: right;">
                                <div style="color: var(--success-green); font-weight: 700;">⭐ 4.6</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="js/app.js"></script>
    </body>

    </html>