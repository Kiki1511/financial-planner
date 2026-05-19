package com.example.financialplanner.service;

import com.example.financialplanner.model.User;

public interface AuthService {
    User registerUser(String username, String email, String phone, String password);
    User loginUser(String username, String password);
}