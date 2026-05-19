package com.example.financialplanner.model;

import java.time.LocalDate;
import java.io.Serializable;

public class Transaction implements Serializable {
    private String id;
    private String description;
    private double amount;
    private String category;
    private LocalDate date;
    private String type; // "Income" atau "Expense"
    private String userId; // Untuk melacak transaksi per pengguna

    public Transaction() {}

    public Transaction(String id, String description, double amount, String category, LocalDate date, String type, String userId) {
        this.id = id;
        this.description = description;
        this.amount = amount;
        this.category = category;
        this.date = date;
        this.type = type;
        this.userId = userId;
    }

    // Getters and Setters
    public String getId() { return id; }
    public void setId(String id) { this.id = id; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public double getAmount() { return amount; }
    public void setAmount(double amount) { this.amount = amount; }
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
    public LocalDate getDate() { return date; }
    public void setDate(LocalDate date) { this.date = date; }
    public String getType() { return type; }
    public void setType(String type) { this.type = type; }
    public String getUserId() { return userId; }
    public void setUserId(String userId) { this.userId = userId; }
}
