package com.example.financialplanner.controller;

import com.example.financialplanner.model.User;
import com.example.financialplanner.service.AuthService;
import com.example.financialplanner.service.AuthServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException; // <- Import ini sudah ada dan benar

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private AuthService authService;

    public LoginServlet() {
        this.authService = new AuthServiceImpl();
    }

    // Metode doPost sudah benar
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        User user = authService.loginUser(username, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("loggedInUser", user.getId()); // Simpan ID user ke sesi
            session.setAttribute("loggedInUsername", user.getUsername()); // Simpan username ke sesi
            System.out.println("Login berhasil untuk user ID: " + user.getId());
            response.sendRedirect(request.getContextPath() + "/dashboard.jsp?loggedIn=true");
        } else {
            request.setAttribute("loginError", "Username atau password salah!");
            request.getRequestDispatcher("/loginForm.jsp").forward(request, response);
        }
    }

    // Metode doGet sudah benar, ini yang error pada tangkapan layar Anda
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/loginForm.jsp").forward(request, response);
    }
}