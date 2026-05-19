package com.example.financialplanner.model;

import java.io.Serializable;

public class Category implements Serializable {
    private String name;
    private String type; // "Income" atau "Expense"

    public Category() {}

    public Category(String name, String type) {
        this.name = name;
        this.type = type;
    }

    // Getters and Setters
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getType() { return type; }
    public void setType(String type) { this.type = type; }
}
