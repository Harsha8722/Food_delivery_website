# 🍕 FoodExpress - Premium Food Delivery Web App

![FoodExpress Landing Page](screenshots/frontpage.png)

> A full-stack, enterprise-grade Food Delivery Application built with **Java (JSP/Servlets)**, **MySQL**, and modern **Glassmorphism UI** design.

---

## ✨ Key Features Showcase

### 🏠 Modern Landing Page
Features a responsive hero section with fade-in animations and direct search functionality.
![Landing Page](screenshots/frontpage.png)

### 🔐 Secure Authentication
Complete user authentication system with secure login, registration, and session management.
- **Role-based Access**: Separate flows for Customers and Admins.
- **Session Security**: Protected routes and secure logout.
![User Login](screenshots/userlogin.png)

### 🍽️ Interactive Restaurant Browsing
Browse restaurants with dynamic search and filtering capabilities.
- **Search**: Filter by name or cuisine.
- **Responsive Grid**: Beautiful card layout for restaurant listings.
![Restaurant Listing](screenshots/restaurant.png)

### 📋 Dynamic Menu System
Select from a variety of cuisines with real-time cart updates.
- **Add to Cart**: Seamless AJAX-based cart management.
- **Live Updates**: Instant price calculations and cart badge updates.
![Menu Interface](screenshots/Menubar.png)

### 💳 Secure Checkout & Payment
Streamlined checkout process with order summary and payment gateway integration simulation.
- **Order Contorl**: Address management and payment method selection.
- **Price Calculation**: Automatic tax and delivery fee calculation.
![Checkout Page](screenshots/Payment.png)

### 🚚 Real-Time Order Tracking
Track your food delivery status in real-time with visual progress indicators.
- **Visual Timeline**: See exactly when your order is prepared, picked up, and delivered.
- **Live Updates**: Dynamic status changes without refreshing.
![Order Tracking](screenshots/OrderTrack.png)

---

## 🛠️ Technology Stack

| Layer | Technologies |
|-------|--------------|
| **Frontend** | JSP, HTML5, CSS3 (Glassmorphism), JavaScript (ES6+), AJAX |
| **Backend** | Java Servlets, JSP Standard Tag Library (JSTL) |
| **Database** | MySQL 8.0, JDBC, Connection Pooling |
| **Build & Deploy**| Apache Maven, Apache Tomcat 9.0 |
| **Architecture** | MVC Pattern (Model-View-Controller), DAO Pattern |

---

## 🚀 Quick Setup Guide

### Prerequisites
- **Java JDK 8+**
- **Apache Tomcat 9.0+**
- **MySQL Server**
- **Apache Maven**

### Installation

1.  **Clone the Repository**
    ```bash
    git clone https://github.com/yourusername/FoodExpress.git
    cd FoodExpress
    ```

2.  **Setup Database**
    ```bash
    # Login to MySQL
    mysql -u root -p
    
    # Run the schema script
    source database/schema.sql;
    ```

3.  **Build and Deploy**
    ```bash
    # Build with Maven
    mvn clean package
    
    # Copy WAR to Tomcat webapps folder
    cp target/food-delivery.war $CATALINA_HOME/webapps/
    ```

4.  **Run Application**
    Access at: `http://localhost:8080/food-delivery/`

---

## 👤 User Roles & Credentials

### **Admin Dashboard**
- **Email:** `admin@foodexpress.com`
- **Password:** `admin123`
- *Features: view total revenue, manage orders, update status.*

### **Customer Account**
- **Email:** `john@example.com`
- **Password:** `password123`
- *Features: browse, order, track, profile management.*

---

## 📂 Project Structure

```
Food_delivery/
├── src/main/java/          # Java Source Code (MVC)
│   ├── controller/         # Servlets
│   ├── model/              # POJOs
│   ├── dao/                # Data Access Objects
│   └── util/               # Database Connection
├── webapp/                 # Web Content
│   ├── assets/             # CSS, JS, Images
│   ├── WEB-INF/            # Configuration
│   └── *.jsp               # Views
├── database/               # SQL Scripts
└── screenshots/            # Project Showcase Images
```

---

## 📄 License
This project is open-source and available under the [MIT License](LICENSE).

---
*Built with ❤️ by [Your Name]*
