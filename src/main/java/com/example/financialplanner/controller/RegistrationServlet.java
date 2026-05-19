package com.example.financialplanner.controller;

import com.example.financialplanner.model.User;
import com.example.financialplanner.service.AuthService;
import com.example.financialplanner.service.AuthServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {
    private AuthService authService;

    public RegistrationServlet() {
        this.authService = new AuthServiceImpl();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");

        User registeredUser = authService.registerUser(username, email, phone, password);

        if (registeredUser != null) {
            response.sendRedirect(request.getContextPath() + "/loginForm.jsp?registrationSuccess=true");
        } else {
            request.setAttribute("errorMessage", "Username atau Email sudah ada!");
            request.getRequestDispatcher("/registrationForm.jsp").forward(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/registrationForm.jsp").forward(request, response);
    }
}
