package com.example.financialplanner.dao;

import com.example.financialplanner.model.Transaction;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.UUID;

public class TransactionDAO extends BaseDAO {
    private static List<Transaction> transactions = Collections.synchronizedList(new ArrayList<>());

    public TransactionDAO() {
        super();
        connect();
    }

    public void addTransaction(Transaction transaction) {
        if (transaction.getId() == null || transaction.getId().isEmpty()) {
            transaction.setId(UUID.randomUUID().toString());
        }
        transactions.add(transaction);
        System.out.println("Transaction added (DAO): " + transaction.getDescription()); // Debug log
        logOperation("Transaction added: " + transaction.getDescription() + " (" + transaction.getType() + ")");
    }

    public List<Transaction> getAllTransactions() {
        logOperation("Fetching all transactions.");
        // Return a copy to prevent external direct modification
        return new ArrayList<>(transactions);
    }

    public List<Transaction> getTransactionsByUserId(String userId) {
        logOperation("Fetching transactions for userId: " + userId);
        List<Transaction> userTransactions = new ArrayList<>();
        for (Transaction t : transactions) {
            if (t.getUserId().equals(userId)) {
                userTransactions.add(t);
            }
        }
        return userTransactions;
    }
}
