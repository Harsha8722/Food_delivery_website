-- ========================================
-- FOOD DELIVERY DATABASE SCHEMA
-- ========================================
-- Database: foodexpress
-- Username: root
-- Password: Gowda@789
-- ========================================

-- Create database
DROP DATABASE IF EXISTS foodexpress;
CREATE DATABASE foodexpress;
USE foodexpress;

-- ========================================
-- USERS TABLE
-- ========================================
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(255),
    city VARCHAR(50),
    zip_code VARCHAR(10),
    role ENUM('customer', 'admin', 'restaurant_owner') DEFAULT 'customer',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ========================================
-- RESTAURANTS TABLE
-- ========================================
CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    cuisine_type VARCHAR(50),
    image_url VARCHAR(255),
    rating DECIMAL(2,1) DEFAULT 0.0,
    review_count INT DEFAULT 0,
    delivery_time VARCHAR(20),
    minimum_order DECIMAL(10,2) DEFAULT 0.00,
    delivery_fee DECIMAL(10,2) DEFAULT 3.99,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ========================================
-- MENU ITEMS TABLE
-- ========================================
CREATE TABLE menu_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    image_url VARCHAR(255),
    is_available BOOLEAN DEFAULT TRUE,
    is_popular BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id) ON DELETE CASCADE
);

-- ========================================
-- ORDERS TABLE
-- ========================================
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    order_number VARCHAR(20) UNIQUE NOT NULL,
    status ENUM('pending', 'confirmed', 'preparing', 'on_the_way', 'delivered', 'cancelled') DEFAULT 'pending',
    subtotal DECIMAL(10,2) NOT NULL,
    delivery_fee DECIMAL(10,2) DEFAULT 3.99,
    tax DECIMAL(10,2) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    delivery_address VARCHAR(255) NOT NULL,
    delivery_city VARCHAR(50) NOT NULL,
    delivery_zip VARCHAR(10) NOT NULL,
    delivery_instructions TEXT,
    payment_method VARCHAR(50) DEFAULT 'card',
    payment_status ENUM('pending', 'completed', 'failed') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id) ON DELETE CASCADE
);

-- ========================================
-- ORDER ITEMS TABLE
-- ========================================
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (item_id) REFERENCES menu_items(item_id) ON DELETE CASCADE
);

-- ========================================
-- SAMPLE DATA - USERS
-- ========================================
INSERT INTO users (first_name, last_name, email, password, phone, address, city, zip_code, role) VALUES
('Admin', 'User', 'admin@foodexpress.com', 'admin123', '+1-555-0001', '123 Admin St', 'New York', '10001', 'admin'),
('John', 'Doe', 'john@example.com', 'password123', '+1-555-0100', '456 Oak Ave', 'New York', '10002', 'customer'),
('Jane', 'Smith', 'jane@example.com', 'password123', '+1-555-0101', '789 Pine Rd', 'New York', '10003', 'customer'),
('Mike', 'Johnson', 'mike@example.com', 'password123', '+1-555-0102', '321 Elm St', 'New York', '10004', 'customer');

-- ========================================
-- SAMPLE DATA - RESTAURANTS
-- ========================================
INSERT INTO restaurants (name, description, cuisine_type, image_url, rating, review_count, delivery_time, minimum_order, delivery_fee) VALUES
('The Tasty Bistro', 'Authentic Italian cuisine with fresh ingredients', 'Italian', 'images/restaurant1.jpg', 4.5, 250, '30-40 min', 15.00, 0.00),
('Burger Palace', 'Best burgers in town with premium ingredients', 'American', 'images/restaurant2.jpg', 4.8, 500, '20-30 min', 10.00, 0.00),
('Sushi Master', 'Fresh sushi and authentic Japanese dishes', 'Japanese', 'images/restaurant3.jpg', 4.7, 180, '25-35 min', 20.00, 0.00),
('Taco Fiesta', 'Delicious Mexican tacos and burritos', 'Mexican', 'images/restaurant4.jpg', 4.6, 320, '15-25 min', 12.00, 0.00),
('Noodle House', 'Traditional Chinese noodles and wok dishes', 'Chinese', 'images/restaurant5.jpg', 4.4, 150, '20-30 min', 15.00, 0.00),
('BBQ Heaven', 'Smoky BBQ and grilled specialties', 'BBQ', 'images/restaurant6.jpg', 4.9, 400, '30-45 min', 25.00, 0.00);

-- ========================================
-- SAMPLE DATA - MENU ITEMS
-- ========================================
-- The Tasty Bistro Menu
INSERT INTO menu_items (restaurant_id, name, description, category, price, image_url, is_popular) VALUES
(1, 'Margherita Pizza', 'Fresh mozzarella, tomato sauce, basil', 'Pizza', 12.99, 'images/food1.jpg', TRUE),
(1, 'Spaghetti Carbonara', 'Creamy sauce with bacon and parmesan', 'Pasta', 14.99, 'images/food2.jpg', TRUE),
(1, 'Caesar Salad', 'Romaine lettuce, croutons, parmesan', 'Salad', 9.99, 'images/food3.jpg', TRUE),
(1, 'Chicken Alfredo', 'Grilled chicken with creamy alfredo sauce', 'Pasta', 16.99, 'images/food4.jpg', FALSE),
(1, 'Lasagna', 'Layered pasta with meat and cheese', 'Pasta', 15.99, 'images/food5.jpg', FALSE),
(1, 'Pesto Pasta', 'Penne with fresh basil pesto sauce', 'Pasta', 13.99, 'images/food6.jpg', FALSE),
(1, 'Tiramisu', 'Classic Italian dessert', 'Dessert', 7.99, 'images/dessert1.jpg', FALSE),
(1, 'Panna Cotta', 'Creamy vanilla dessert', 'Dessert', 6.99, 'images/dessert2.jpg', FALSE);

-- Burger Palace Menu
INSERT INTO menu_items (restaurant_id, name, description, category, price, is_popular) VALUES
(2, 'Classic Burger', 'Beef patty, lettuce, tomato, onion', 'Burger', 11.99, TRUE),
(2, 'Cheese Burger', 'Double cheese, beef patty, special sauce', 'Burger', 13.99, TRUE),
(2, 'Bacon Burger', 'Crispy bacon, beef patty, BBQ sauce', 'Burger', 14.99, TRUE),
(2, 'French Fries', 'Crispy golden fries', 'Sides', 4.99, FALSE),
(2, 'Onion Rings', 'Breaded and fried onion rings', 'Sides', 5.99, FALSE);

-- Sushi Master Menu
INSERT INTO menu_items (restaurant_id, name, description, category, price, is_popular) VALUES
(3, 'California Roll', '8 pieces with crab and avocado', 'Sushi', 10.99, TRUE),
(3, 'Salmon Nigiri', '6 pieces of fresh salmon', 'Sushi', 12.99, TRUE),
(3, 'Spicy Tuna Roll', '8 pieces with spicy tuna', 'Sushi', 11.99, TRUE),
(3, 'Miso Soup', 'Traditional Japanese soup', 'Soup', 4.99, FALSE),
(3, 'Edamame', 'Steamed soybeans with salt', 'Appetizer', 5.99, FALSE);

-- Taco Fiesta Menu
INSERT INTO menu_items (restaurant_id, name, description, category, price, is_popular) VALUES
(4, 'Beef Tacos', '3 soft shell tacos with seasoned beef', 'Tacos', 9.99, TRUE),
(4, 'Chicken Burrito', 'Large burrito with grilled chicken', 'Burritos', 12.99, TRUE),
(4, 'Veggie Quesadilla', 'Cheese quesadilla with vegetables', 'Quesadillas', 10.99, FALSE),
(4, 'Nachos Supreme', 'Loaded nachos with cheese and toppings', 'Appetizer', 11.99, TRUE),
(4, 'Churros', 'Sweet cinnamon churros', 'Dessert', 6.99, FALSE);

-- ========================================
-- SAMPLE DATA - ORDERS
-- ========================================
INSERT INTO orders (user_id, restaurant_id, order_number, status, subtotal, delivery_fee, tax, total_amount, delivery_address, delivery_city, delivery_zip) VALUES
(2, 1, 'ORD12345', 'delivered', 42.97, 0.00, 3.44, 46.41, '456 Oak Ave', 'New York', '10002'),
(3, 2, 'ORD12346', 'preparing', 28.98, 0.00, 2.32, 31.30, '789 Pine Rd', 'New York', '10003'),
(4, 3, 'ORD12347', 'on_the_way', 23.98, 0.00, 1.92, 25.90, '321 Elm St', 'New York', '10004'),
(2, 1, 'ORD12348', 'pending', 49.96, 0.00, 4.00, 53.96, '456 Oak Ave', 'New York', '10002'),
(3, 4, 'ORD12349', 'delivered', 35.96, 0.00, 2.88, 38.84, '789 Pine Rd', 'New York', '10003');

-- ========================================
-- SAMPLE DATA - ORDER ITEMS
-- ========================================
INSERT INTO order_items (order_id, item_id, quantity, price, subtotal) VALUES
-- Order 1
(1, 1, 2, 12.99, 25.98),
(1, 2, 1, 14.99, 14.99),
(1, 7, 1, 7.99, 7.99),
-- Order 2
(2, 9, 1, 11.99, 11.99),
(2, 10, 1, 13.99, 13.99),
-- Order 3
(3, 14, 1, 10.99, 10.99),
(3, 15, 1, 12.99, 12.99),
-- Order 4
(4, 1, 1, 12.99, 12.99),
(4, 4, 1, 16.99, 16.99),
(4, 5, 1, 15.99, 15.99),
-- Order 5
(5, 18, 2, 9.99, 19.98),
(5, 19, 1, 12.99, 12.99);

-- ========================================
-- INDEXES FOR PERFORMANCE
-- ========================================
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_restaurant_cuisine ON restaurants(cuisine_type);
CREATE INDEX idx_restaurant_rating ON restaurants(rating);
CREATE INDEX idx_menu_restaurant ON menu_items(restaurant_id);
CREATE INDEX idx_order_user ON orders(user_id);
CREATE INDEX idx_order_restaurant ON orders(restaurant_id);
CREATE INDEX idx_order_status ON orders(status);
CREATE INDEX idx_order_number ON orders(order_number);

-- ========================================
-- VIEWS FOR COMMON QUERIES
-- ========================================

-- View for order summary
CREATE VIEW order_summary AS
SELECT 
    o.order_id,
    o.order_number,
    o.status,
    o.total_amount,
    o.created_at,
    u.first_name,
    u.last_name,
    u.email,
    r.name AS restaurant_name
FROM orders o
JOIN users u ON o.user_id = u.user_id
JOIN restaurants r ON o.restaurant_id = r.restaurant_id;

-- View for popular menu items
CREATE VIEW popular_items AS
SELECT 
    m.item_id,
    m.name,
    m.description,
    m.category,
    m.price,
    m.image_url,
    r.name AS restaurant_name,
    r.cuisine_type
FROM menu_items m
JOIN restaurants r ON m.restaurant_id = r.restaurant_id
WHERE m.is_popular = TRUE AND m.is_available = TRUE;

COMMIT;
