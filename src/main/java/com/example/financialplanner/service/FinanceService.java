package com.example.financialplanner.service;

import com.example.financialplanner.dao.CategoryDAO;
import com.example.financialplanner.dao.TransactionDAO;
import com.example.financialplanner.model.Category;
import com.example.financialplanner.model.Transaction;
import java.time.LocalDate;
import java.util.List;

public class FinanceService {
    private TransactionDAO transactionDAO;
    private CategoryDAO categoryDAO;

    public FinanceService() {
        this.transactionDAO = new TransactionDAO();
        this.categoryDAO = new CategoryDAO();
    }

    public void addTransaction(String description, double amount, String category, LocalDate date, String type, String userId) {
        Transaction newTransaction = new Transaction(null, description, amount, category, date, type, userId);
        transactionDAO.addTransaction(newTransaction);
        System.out.println("FinanceService: Transaksi ditambahkan: " + description + " untuk user " + userId); // Debug log
    }

    public List<Transaction> getTransactionsByUserId(String userId) {
        return transactionDAO.getTransactionsByUserId(userId);
    }
    
    public List<Category> getCategoriesByType(String type) {
        return categoryDAO.getCategoriesByType(type);
    }
}
