package com.example.financialplanner.dao;

public class BaseDAO {
    protected String dataSourceInfo = "In-memory Data Storage";

    public void connect() {
        System.out.println("Connecting to data source: " + dataSourceInfo);
    }

    protected void logOperation(String operation) {
        System.out.println("DAO Operation Log: " + operation);
    }
}
