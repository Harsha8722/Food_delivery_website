package com.foodexpress.model;

import java.sql.Timestamp;

/**
 * MenuItem Model Class
 */
public class MenuItem {
    private int itemId;
    private int restaurantId;
    private String name;
    private String description;
    private String category;
    private double price;
    private String imageUrl;
    private boolean isAvailable;
    private boolean isPopular;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    
    // Constructors
    public MenuItem() {}
    
    public MenuItem(int restaurantId, String name, double price, String category) {
        this.restaurantId = restaurantId;
        this.name = name;
        this.price = price;
        this.category = category;
        this.isAvailable = true;
        this.isPopular = false;
    }
    
    // Getters and Setters
    public int getItemId() {
        return itemId;
    }
    
    public void setItemId(int itemId) {
        this.itemId = itemId;
    }
    
    public int getRestaurantId() {
        return restaurantId;
    }
    
    public void setRestaurantId(int restaurantId) {
        this.restaurantId = restaurantId;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public String getCategory() {
        return category;
    }
    
    public void setCategory(String category) {
        this.category = category;
    }
    
    public double getPrice() {
        return price;
    }
    
    public void setPrice(double price) {
        this.price = price;
    }
    
    public String getImageUrl() {
        return imageUrl;
    }
    
    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }
    
    public boolean isAvailable() {
        return isAvailable;
    }
    
    public void setAvailable(boolean available) {
        isAvailable = available;
    }
    
    public boolean isPopular() {
        return isPopular;
    }
    
    public void setPopular(boolean popular) {
        isPopular = popular;
    }
    
    public Timestamp getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
    
    public Timestamp getUpdatedAt() {
        return updatedAt;
    }
    
    public void setUpdatedAt(Timestamp updatedAt) {
        this.updatedAt = updatedAt;
    }
    
    @Override
    public String toString() {
        return "MenuItem{" +
                "itemId=" + itemId +
                ", name='" + name + '\'' +
                ", category='" + category + '\'' +
                ", price=" + price +
                ", isAvailable=" + isAvailable +
                '}';
    }
}
