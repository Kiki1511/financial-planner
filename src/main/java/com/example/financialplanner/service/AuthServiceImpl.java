package com.example.financialplanner.service;

import com.example.financialplanner.dao.UserDAO;
import com.example.financialplanner.model.User;

public class AuthServiceImpl implements AuthService {
    private UserDAO userDAO;

    public AuthServiceImpl() {
        this.userDAO = new UserDAO();
    }

    public User registerUser(String username, String email, String phone, String password) {
        if (userDAO.findByUsername(username) != null) {
            System.out.println("Registrasi gagal: Username sudah ada.");
            return null;
        }
        if (userDAO.findByEmail(email) != null) {
            System.out.println("Registrasi gagal: Email sudah ada.");
            return null;
        }
        User newUser = new User(null, username, email, phone, password); // ID akan digenerate di DAO
        userDAO.registerUser(newUser);
        System.out.println("User berhasil didaftarkan: " + username);
        return newUser;
    }

    public User loginUser(String username, String password) {
        User user = userDAO.findByUsername(username);
        if (user != null && user.getPassword().equals(password)) { // Perbandingan password sederhana
            System.out.println("User berhasil login: " + username);
            return user;
        }
        System.out.println("Login gagal: Username atau password salah.");
        return null;
    }
}
