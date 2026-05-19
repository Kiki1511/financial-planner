<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Ambil username dan userId dari sesi. Jika tidak ada (belum login), redirect ke login.
    String userId = (String) session.getAttribute("loggedInUser");
    String username = (String) session.getAttribute("loggedInUsername");
    if (userId == null) {
        response.sendRedirect(request.getContextPath() + "/loginForm.jsp");
        return; // Hentikan eksekusi JSP lebih lanjut
    }
%>
<html>
<head>
    <title>Dashboard Financial Planner</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        .header {
            background-color: white;
            color: #333;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }

        .header-left {
            display: flex;
            align-items: center;
        }

        .header-left .logo {
            font-size: 1.8em;
            font-weight: bold;
            color: #007bff;
            margin-right: 30px;
        }

        .nav-links a {
            color: #555;
            text-decoration: none;
            margin-right: 25px;
            font-weight: 500;
            transition: color 0.2s ease;
        }

        .nav-links a:hover {
            color: #007bff;
        }

        .header-right {
            display: flex;
            align-items: center;
            position: relative; /* Untuk positioning pesan sukses */
        }

        .success-message {
            position: absolute;
            top: -30px; /* Sesuaikan posisi vertikal */
            right: 0;
            background-color: #d4edda; /* Warna latar belakang hijau muda */
            color: #155724; /* Warna teks hijau tua */
            padding: 8px 15px;
            border-radius: 5px;
            font-size: 0.9em;
            font-weight: bold;
            display: flex;
            align-items: center;
            gap: 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            white-space: nowrap; /* Mencegah teks pecah baris */
        }

        .success-message .checkmark {
            font-size: 1.2em;
            line-height: 1;
        }

        .account-button {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1em;
            font-weight: 600;
            transition: background-color 0.2s ease;
        }

        .account-button:hover {
            background-color: #0056b3;
        }

        .main-content {
            flex-grow: 1;
            padding: 30px;
            background-color: #f0f2f5;
        }

        .dashboard-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        .dashboard-title {
            font-size: 2.2em;
            color: #333;
            margin: 0;
        }

        .add-transaction-button {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1em;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: background-color 0.2s ease;
        }

        .add-transaction-button:hover {
            background-color: #218838;
        }

        .add-transaction-button .icon {
            font-size: 1.2em;
        }

        .summary-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .card {
            background-color: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.08);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .card-title {
            font-size: 0.9em;
            color: #777;
            margin-bottom: 10px;
        }

        .card-value {
            font-size: 1.8em;
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
        }

        .card-footer {
            display: flex;
            align-items: center;
            font-size: 0.85em;
            color: #555;
        }

        .percentage {
            padding: 3px 8px;
            border-radius: 15px;
            font-weight: bold;
            margin-right: 8px;
            display: flex;
            align-items: center;
            gap: 3px;
        }

        .percentage.positive {
            background-color: #e6ffe6;
            color: #28a745;
        }

        .percentage.negative {
            background-color: #ffe6e6;
            color: #dc3545;
        }

        .status-badge {
            background-color: #e0f7fa;
            color: #007bff;
            padding: 4px 12px;
            border-radius: 15px;
            font-size: 0.8em;
            font-weight: bold;
        }

        .budget-progress-section {
            background-color: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.08);
            margin-bottom: 30px;
        }

        .budget-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .budget-item:last-child {
            margin-bottom: 0;
        }

        .budget-category {
            font-weight: 500;
            color: #333;
            flex: 1;
        }

        .budget-values {
            font-size: 0.9em;
            color: #555;
            margin-left: 15px;
        }

        .progress-bar-container {
            flex: 2;
            height: 8px;
            background-color: #e0e0e0;
            border-radius: 4px;
            overflow: hidden;
            margin-left: 15px;
        }

        .progress-bar {
            height: 100%;
            background-color: #007bff; /* Default blue */
            border-radius: 4px;
        }

        .progress-bar.red {
            background-color: #dc3545; /* Red for over budget */
        }

        .monthly-overview-section {
            background-color: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.08);
        }

        .monthly-overview-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .monthly-overview-header h3 {
            margin: 0;
            color: #333;
        }

        .legend span {
            display: inline-block;
            width: 10px;
            height: 10px;
            border-radius: 50%;
            margin-right: 5px;
        }

        .legend .income-dot { background-color: #007bff; }
        .legend .expenses-dot { background-color: #ffc107; }

        .chart-placeholder {
            width: 100%;
            height: 250px;
            background-color: #f8f8f8;
            border: 1px dashed #ccc;
            display: flex;
            justify-content: center;
            align-items: center;
            color: #888;
            font-size: 1.2em;
            text-align: center;
            box-sizing: border-box;
        }

        /* Quick Actions Section */
        .quick-actions-section {
            background-color: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.08);
            margin-bottom: 30px;
            margin-top: 30px;
        }

        .quick-actions-section h3 {
            margin-top: 0;
            margin-bottom: 20px;
            color: #333;
        }

        .quick-actions-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
        }

        .action-button {
            background-color: #f8f8f8;
            border: 1px solid #eee;
            padding: 25px;
            border-radius: 8px;
            text-align: center;
            text-decoration: none;
            color: #555;
            font-weight: 600;
            transition: all 0.2s ease;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .action-button:hover {
            background-color: #eef;
            border-color: #ccd;
            color: #007bff;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }

        .action-button .icon {
            font-size: 2em;
            margin-bottom: 5px;
        }

        /* Icons for action buttons - using unicode for simplicity */
        .action-button.add-income .icon { color: #007bff; }
        .action-button.add-expense .icon { color: #dc3545; }
        .action-button.view-reports .icon { color: #28a745; }
        .action-button.settings .icon { color: #6f42c1; }


        /* Responsive adjustments */
        @media (max-width: 768px) {
            .header { flex-direction: column; align-items: flex-start; padding: 15px; }
            .nav-links { margin-top: 10px; width: 100%; text-align: center; }
            .nav-links a { margin: 0 10px; }
            .header-right { width: 100%; justify-content: center; margin-top: 15px; }
            .success-message { position: static; margin-bottom: 10px; }
            .dashboard-header { flex-direction: column; align-items: flex-start; }
            .add-transaction-button { width: 100%; margin-top: 15px; }
            .summary-cards { grid-template-columns: 1fr; }
            .quick-actions-grid { grid-template-columns: 1fr; }
        }

        /* Modal Styles */
        .modal {
            display: none; /* Hidden by default */
            position: fixed; /* Stay in place */
            z-index: 1; /* Sit on top */
            left: 0;
            top: 0;
            width: 100%; /* Full width */
            height: 100%; /* Full height */
            overflow: auto; /* Enable scroll if needed */
            background-color: rgba(0,0,0,0.4); /* Black w/ opacity */
            justify-content: center;
            align-items: center;
        }

        .modal-content {
            background-color: #fefefe;
            margin: auto;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
            width: 80%;
            max-width: 500px;
            text-align: center;
            position: relative;
        }

        .modal-content h3 {
            margin-top: 0;
            margin-bottom: 25px;
            color: #333;
            font-size: 1.8em;
        }

        .modal-buttons {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .modal-button {
            padding: 15px;
            border-radius: 8px;
            text-decoration: none;
            font-size: 1.1em;
            font-weight: 600;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            transition: background-color 0.2s ease, box-shadow 0.2s ease;
        }

        .modal-button.income {
            background-color: #28a745; /* Green */
            color: white;
        }

        .modal-button.income:hover {
            background-color: #218838;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        .modal-button.expense {
            background-color: #dc3545; /* Red */
            color: white;
        }

        .modal-button.expense:hover {
            background-color: #c82333;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        .modal-button .icon {
            font-size: 1.5em;
        }

        .close-button {
            position: absolute;
            top: 10px;
            right: 15px;
            color: #aaa;
            font-size: 28px;
            font-weight: bold;
            cursor: pointer;
        }

        .close-button:hover,
        .close-button:focus {
            color: #333;
            text-decoration: none;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="header-left">
            <div class="logo">Rp Monivo</div> <!-- Mengubah ke Monivo sesuai gambar -->
            <div class="nav-links">
                <a href="<%= request.getContextPath() %>/dashboard.jsp">Dashboard</a>
                <a href="<%= request.getContextPath() %>/budgetsGoals.jsp">Budgets & Goals</a>
                <a href="<%= request.getContextPath() %>/transactionHistory.jsp">Reports</a> <!-- Mengarah ke History Transaksi -->
            </div>
        </div>
        <div class="header-right">
            <button class="account-button">Account</button>
        </div>
    </div>

    <div class="main-content">
        <div class="dashboard-header">
            <h2 class="dashboard-title">Financial Dashboard</h2>
            <button class="add-transaction-button" id="openTransactionModal">
                <span class="icon">+</span> Add Transaction
            </button>
        </div>
        <p style="color: #777; margin-top: -15px; margin-bottom: 30px;">Track, plan, and achieve your financial goals</p>

        <div class="summary-cards">
            <div class="card">
                <div class="card-title">Total Balance</div>
                <div class="card-value" id="totalBalance">Rp 8,240.00</div>
                <div class="card-footer">
                    <span class="percentage positive" id="totalBalanceChange">+ 2.5 %</span>
                    <span style="font-size: 1.2em; margin-left: auto;">&#9878;</span> <!-- Simbol Timbangan -->
                </div>
            </div>

            <div class="card">
                <div class="card-title">Monthly Income</div>
                <div class="card-value" id="monthlyIncome">Rp 5,600.00</div>
                <div class="card-footer">
                    <span class="percentage positive" id="monthlyIncomeChange">+ 4.3 %</span>
                    <span style="font-size: 1.2em; margin-left: auto;">&#8593;</span> <!-- Panah Atas -->
                </div>
            </div>

            <div class="card">
                <div class="card-title">Monthly Expenses</div>
                <div class="card-value" id="monthlyExpenses">Rp 3,850.00</div>
                <div class="card-footer">
                    <span class="percentage negative" id="monthlyExpensesChange">+ 1.8 %</span>
                    <span style="font-size: 1.2em; margin-left: auto;">&#8595;</span> <!-- Panah Bawah -->
                </div>
            </div>

            <div class="card">
                <div class="card-title">Savings Rate</div>
                <div class="card-value" id="savingsRate">31.25 %</div>
                <div class="card-footer">
                    <span class="status-badge" id="savingsRateStatus">On Track</span>
                    <span style="font-size: 1.2em; margin-left: auto;">&#9200;</span> <!-- Jam Pasir -->
                </div>
            </div>
        </div>

        <div style="display: flex; gap: 30px; flex-wrap: wrap;">
            <div class="budget-progress-section" style="flex: 2; min-width: 300px;">
                <h3>Budget Progress</h3>
                <div class="budget-item">
                    <div class="budget-category">Perumahan</div>
                    <div class="budget-values" id="housingBudget">Rp 1,200/Rp 1,500</div>
                    <div class="progress-bar-container"><div class="progress-bar" id="housingProgressBar" style="width: 80%;"></div></div>
                </div>
                <div class="budget-item">
                    <div class="budget-category">Makanan</div>
                    <div class="budget-values" id="foodBudget">Rp 450/Rp 600</div>
                    <div class="progress-bar-container"><div class="progress-bar" id="foodProgressBar" style="width: 75%;"></div></div>
                </div>
                <div class="budget-item">
                    <div class="budget-category">Transportasi</div>
                    <div class="budget-values" id="transportationBudget">Rp 320/Rp 400</div>
                    <div class="progress-bar-container"><div class="progress-bar" id="transportationProgressBar" style="width: 80%;"></div></div>
                </div>
                <div class="budget-item">
                    <div class="budget-category">Hiburan</div>
                    <div class="budget-values" id="entertainmentBudget">Rp 350/Rp 300</div>
                    <div class="progress-bar-container"><div class="progress-bar red" id="entertainmentProgressBar" style="width: 100%;"></div></div>
                </div>
                <div class="budget-item">
                    <div class="budget-category">Tagihan</div>
                    <div class="budget-values" id="utilitiesBudget">Rp 180/Rp 250</div>
                    <div class="progress-bar-container"><div class="progress-bar" id="utilitiesProgressBar" style="width: 72%;"></div></div>
                </div>
            </div>

            <div class="monthly-overview-section" style="flex: 3; min-width: 400px;">
                <div class="monthly-overview-header">
                    <h3>Gambaran Bulanan</h3>
                    <div class="legend">
                        <span class="income-dot"></span> Pemasukan
                        <span class="expenses-dot"></span> Pengeluaran
                    </div>
                </div>
                <div class="chart-placeholder">
                                        <p>Grafik akan muncul di sini (data statis)</p>
                </div>
            </div>
        </div>

        <div class="quick-actions-section">
            <h3>Aksi Cepat</h3>
            <div class="quick-actions-grid">
                <a href="<%= request.getContextPath() %>/addIncome.jsp" class="action-button add-income">
                    <span class="icon">&#x2795;</span>
                    Tambah Pemasukan
                </a>
                <a href="<%= request.getContextPath() %>/addExpense.jsp" class="action-button add-expense">
                    <span class="icon">&#128247;</span>
                    Tambah Pengeluaran
                </a>
                <a href="<%= request.getContextPath() %>/transactionHistory.jsp" class="action-button view-reports">
                    <span class="icon">&#128200;</span>
                    Lihat Laporan
                </a>
                <a href="<%= request.getContextPath() %>/logout.jsp" class="action-button settings">
                    <span class="icon">&#9881;</span>
                    Pengaturan
                </a>
            </div>
        </div>
    </div>

    <!-- The Modal -->
    <div id="transactionModal" class="modal">
        <div class="modal-content">
            <span class="close-button" id="closeTransactionModal">&times;</span>
            <h3>Tambah Transaksi Baru</h3>
            <div class="modal-buttons">
                <a href="<%= request.getContextPath() %>/addIncome.jsp" class="modal-button income">
                    <span class="icon">+</span> Pemasukan
                </a>
                <a href="<%= request.getContextPath() %>/addExpense.jsp" class="modal-button expense">
                    <span class="icon">-</span> Pengeluaran
                </a>
            </div>
        </div>
    </div>

    <script>
        // Logika untuk menampilkan pesan sukses login/transaksi
        window.onload = function() {
            const urlParams = new URLSearchParams(window.location.search);
            const loggedIn = urlParams.get('loggedIn'); // Untuk pesan "Anda berhasil login!"
            const transactionAdded = urlParams.get('transactionAdded'); // Untuk pesan "Transaksi berhasil ditambahkan!"

            const successMessageDiv = document.getElementById('loginSuccessMessage'); // Periksa ID ini, sebelumnya 'transactionSuccessMessage'
            
            // Logika untuk pesan login berhasil
            if (loggedIn === 'true') {
                if (successMessageDiv) {
                    successMessageDiv.style.display = 'flex';
                    successMessageDiv.innerHTML = '<span class="checkmark">&#10004;</span> Anda berhasil login!'; // Set pesan login
                    setTimeout(() => {
                        successMessageDiv.style.display = 'none';
                        // Hapus parameter dari URL
                        const newUrl = window.location.protocol + "//" + window.location.host + window.location.pathname;
                        window.history.replaceState({ path: newUrl }, '', newUrl);
                    }, 5000);
                }
            } 
            // Logika untuk pesan transaksi berhasil (jika datang dari halaman transaksi)
            else if (transactionAdded === 'true') {
                 if (successMessageDiv) {
                    successMessageDiv.style.display = 'flex';
                    successMessageDiv.innerHTML = '<span class="checkmark">&#10004;</span> Transaksi berhasil ditambahkan!'; // Set pesan transaksi
                     setTimeout(() => {
                        successMessageDiv.style.display = 'none';
                        const newUrl = window.location.protocol + "//" + window.location.host + window.location.pathname;
                        window.history.replaceState({ path: newUrl }, '', newUrl);
                    }, 5000);
                }
            } else {
                // Sembunyikan jika tidak ada pesan
                if (successMessageDiv) {
                    successMessageDiv.style.display = 'none';
                }
            }
        };

        // --- Logika Modal ---
        const openModalBtn = document.getElementById('openTransactionModal');
        const modal = document.getElementById('transactionModal');
        const closeModalBtn = document.getElementById('closeTransactionModal');

        if(openModalBtn) { // Pastikan tombol ada sebelum menambahkan event listener
            openModalBtn.onclick = function() {
                modal.style.display = 'flex';
            }
        }

        if(closeModalBtn) { // Pastikan tombol ada
            closeModalBtn.onclick = function() {
                modal.style.display = 'none';
            }
        }
        
        window.onclick = function(event) {
            if (event.target == modal) {
                modal.style.display = 'none';
            }
        }
    </script>
</body>
</html>
