package com.example.financialplanner.dao;

import com.example.financialplanner.model.User;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.UUID;

public class UserDAO extends BaseDAO {
    private static List<User> users = Collections.synchronizedList(new ArrayList<>());

    public UserDAO() {
        super();
        connect();
    }

    public void registerUser(User user) {
        if (user.getId() == null || user.getId().isEmpty()) {
            user.setId(UUID.randomUUID().toString());
        }
        users.add(user);
        logOperation("User registered: " + user.getUsername());
    }

    public User findByUsername(String username) {
        logOperation("Searching user by username: " + username);
        for (User user : users) {
            if (user.getUsername().equals(username)) {
                return user;
            }
        }
        return null;
    }

    public User findByEmail(String email) {
        logOperation("Searching user by email: " + email);
        for (User user : users) {
            if (user.getEmail() != null && user.getEmail().equals(email)) {
                return user;
            }
        }
        return null;
    }
}
