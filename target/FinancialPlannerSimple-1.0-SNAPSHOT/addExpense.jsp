<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.financialplanner.service.FinanceService" %>
<%@ page import="com.example.financialplanner.model.Category" %>
<%@ page import="java.util.List" %>
<%@ page import="java.time.LocalDate" %>
<%
    String userId = (String) session.getAttribute("loggedInUser");
    if (userId == null) { // Pastikan user sudah login
        response.sendRedirect(request.getContextPath() + "/loginForm.jsp");
        return;
    }

    FinanceService financeService = new FinanceService();
    List<Category> expenseCategories = financeService.getCategoriesByType("Expense");
    String today = LocalDate.now().toString();
%>
<html>
<head>
    <title>Tambah Pengeluaran</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; background-color: #f4f4f4; text-align: center;}
        .form-container { background-color: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); max-width: 400px; margin: 20px auto;}
        h2 { color: #0056b3; }
        input[type="text"], input[type="number"], input[type="date"], select { width: calc(100% - 22px); padding: 10px; margin-bottom: 10px; border: 1px solid #ddd; border-radius: 4px; }
        label { display: block; text-align: left; margin-bottom: 5px; font-weight: bold; }
        button { background-color: #dc3545; color: white; padding: 10px 15px; border: none; border-radius: 4px; cursor: pointer; width: 100%; }
        button:hover { background-color: #c82333; }
        .error { color: red; margin-bottom: 10px; }
        a { text-decoration: none; color: #007bff; }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Tambah Pengeluaran Baru</h2>
        <% if (request.getAttribute("error") != null) { %>
            <p class="error"><%= request.getAttribute("error") %></p>
        <% } %>
        <form action="addExpense" method="post">
            <label for="description">Deskripsi:</label>
            <input type="text" id="description" name="description" required /><br/>
            <label for="category">Kategori:</label>
            <select id="category" name="category" required>
                <% for (Category cat : expenseCategories) { %>
                    <option value="<%= cat.getName() %>"><%= cat.getName() %></option>
                <% } %>
            </select><br/>
            <label for="amount">Jumlah (Rp):</label>
            <input type="number" id="amount" name="amount" step="0.01" required /><br/>
            <label for="date">Tanggal:</label>
            <input type="date" id="date" name="date" value="<%= today %>" required /><br/>
            <button type="submit">Tambah Pengeluaran</button>
        </form>
        <p><a href="dashboard.jsp">Kembali ke Dashboard</a></p>
    </div>
</body>
</html>
