package com.example.hotel.model;

public class Room {
    private final int id;
    private final String name;
    private final String description;
    private final double price;
    private final String imageUrl;
    private String status;

    public Room(int id, String name, String description, double price, String imageUrl, String status) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.price = price;
        this.imageUrl = imageUrl;
        this.status = status;
    }

    public int getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getDescription() {
        return description;
    }

    public double getPrice() {
        return price;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
