package com.example.financialplanner.controller;

import com.example.financialplanner.service.FinanceService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;

@WebServlet("/addExpense")
public class AddExpenseServlet extends HttpServlet {
    private FinanceService financeService = new FinanceService();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        String userId = (session != null && session.getAttribute("loggedInUser") != null) ? (String) session.getAttribute("loggedInUser") : "guest";

        String description = request.getParameter("description");
        String category = request.getParameter("category");
        String amountStr = request.getParameter("amount");
        String dateStr = request.getParameter("date");

        if (description == null || description.isEmpty() ||
            category == null || category.isEmpty() ||
            amountStr == null || amountStr.isEmpty() ||
            dateStr == null || dateStr.isEmpty()) {
            request.setAttribute("error", "Semua kolom wajib diisi.");
            request.getRequestDispatcher("/addExpense.jsp").forward(request, response);
            return;
        }

        try {
            double amount = Double.parseDouble(amountStr);
            LocalDate date = LocalDate.parse(dateStr);

            financeService.addTransaction(description, amount, category, date, "Expense", userId);
            System.out.println("AddExpenseServlet: Transaksi berhasil ditambahkan."); // Debug log
            response.sendRedirect(request.getContextPath() + "/transactionHistory.jsp?transactionAdded=true");
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Format jumlah tidak valid.");
            request.getRequestDispatcher("/addExpense.jsp").forward(request, response);
        } catch (DateTimeParseException e) {
            request.setAttribute("error", "Format tanggal tidak valid.");
            request.getRequestDispatcher("/addExpense.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Terjadi kesalahan tak terduga: " + e.getMessage());
            request.getRequestDispatcher("/addExpense.jsp").forward(request, response);
            e.printStackTrace();
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/addExpense.jsp").forward(request, response);
    }
}
