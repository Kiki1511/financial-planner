<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.financialplanner.service.FinanceService" %>
<%@ page import="com.example.financialplanner.model.Transaction" %>
<%@ page import="java.util.List" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page import="java.util.Collections" %>
<%@ page import="java.util.Comparator" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%!
    private static NumberFormat currencyFormatter = NumberFormat.getCurrencyInstance(new Locale("id", "ID"));

    String formatRupiah(double amount) {
        // Menggunakan NumberFormat untuk format mata uang
        // Ini akan otomatis menambahkan simbol mata uang dan pemisah ribuan
        return currencyFormatter.format(amount);
    }
%>

<%
    // Pastikan user sudah login sebelum mengakses halaman ini
    String userId = (String) session.getAttribute("loggedInUser");
    if (userId == null) {
        response.sendRedirect(request.getContextPath() + "/loginForm.jsp");
        return; // Hentikan eksekusi JSP
    }

    FinanceService financeService = new FinanceService();
    List<Transaction> transactions = financeService.getTransactionsByUserId(userId);
    
    // Urutkan transaksi berdasarkan tanggal terbaru
    Collections.sort(transactions, Comparator.comparing(Transaction::getDate).reversed());

    DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("dd MMMM yyyy");

    // --- Perhitungan Total Pemasukan, Pengeluaran, dan Saldo ---
    double totalIncome = 0;
    double totalExpense = 0;

    for (Transaction t : transactions) {
        if (t.getType().equals("Income")) {
            totalIncome += t.getAmount();
        } else if (t.getType().equals("Expense")) {
            totalExpense += t.getAmount();
        }
    }
    double netBalance = totalIncome - totalExpense;
%>
<html>
<head>
    <title>Riwayat Transaksi</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; background-color: #f4f4f4;}
        .container { background-color: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); max-width: 800px; margin: 20px auto;}
        h2 { color: #0056b3; text-align: center; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
        .income { color: green; font-weight: bold; }
        .expense { color: red; font-weight: bold; }
        .no-transactions { text-align: center; color: #777; padding: 20px; }
        .back-link { display: block; text-align: center; margin-top: 20px; color: #007bff; text-decoration: none; }
        .back-link:hover { text-decoration: underline; }
        .message { color: green; font-weight: bold; text-align: center; margin-bottom: 15px;}
        .summary-box {
            background-color: #e9ecef;
            padding: 15px;
            border-radius: 8px;
            margin-top: 30px;
            border: 1px solid #ddd;
        }
        .summary-item {
            display: flex;
            justify-content: space-between;
            padding: 5px 0;
            border-bottom: 1px dashed #ccc;
        }
        .summary-item:last-child {
            border-bottom: none;
            font-weight: bold;
            margin-top: 10px;
            font-size: 1.1em;
        }
        .summary-item span:first-child {
            color: #555;
        }
        .summary-item span:last-child {
            color: #007bff; /* Warna biru untuk saldo bersih */
        }
        .summary-item .income-value {
            color: green;
        }
        .summary-item .expense-value {
            color: red;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Riwayat Transaksi</h2>
        <% if (request.getParameter("transactionAdded") != null && request.getParameter("transactionAdded").equals("true")) { %>
            <p class="message">Transaksi berhasil ditambahkan!</p>
        <% } %>

        <% if (transactions.isEmpty()) { %>
            <p class="no-transactions">Belum ada transaksi yang tercatat untuk Anda.</p>
        <% } else { %>
            <table>
                <thead>
                    <tr>
                        <th>Tanggal</th>
                        <th>Deskripsi</th>
                        <th>Kategori</th>
                        <th>Tipe</th>
                        <th>Jumlah</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Transaction t : transactions) { %>
                        <tr>
                            <td><%= t.getDate().format(dateFormatter) %></td>
                            <td><%= t.getDescription() %></td>
                            <td><%= t.getCategory() %></td>
                            <td class="<%= t.getType().toLowerCase() %>"><%= t.getType() %></td>
                            <td class="<%= t.getType().toLowerCase() %>"><%= formatRupiah(t.getAmount()) %></td>
                        </tr>
                    <% } %>
                </tbody>
            </table>

            <div class="summary-box">
                <h3>Ringkasan Total</h3>
                <div class="summary-item">
                    <span>Total Pemasukan:</span> <span class="income-value"><%= formatRupiah(totalIncome) %></span>
                </div>
                <div class="summary-item">
                    <span>Total Pengeluaran:</span> <span class="expense-value"><%= formatRupiah(totalExpense) %></span>
                </div>
                <div class="summary-item">
                    <span>Saldo Bersih:</span> <span><%= formatRupiah(netBalance) %></span>
                </div>
            </div>
        <% } %>
        <p><a href="dashboard.jsp" class="back-link">Kembali ke Dashboard</a></p>
    </div>
</body>
</html>
