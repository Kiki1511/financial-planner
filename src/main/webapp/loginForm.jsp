<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Login Akun Financial Planner</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f2f5;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }

        .container {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            display: flex;
            width: 80%;
            max-width: 900px;
        }

        .left-panel {
            background-color: #2D2A2A; /* Warna latar belakang gelap sesuai gambar */
            color: white;
            padding: 40px;
            text-align: center;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            flex: 1;
            min-width: 300px;
        }

        .left-panel img {
            max-width: 150px; /* Ukuran logo */
            margin-bottom: 20px;
        }

        .left-panel h2 {
            font-size: 1.8em;
            margin: 0;
            color: #D4AF37; /* Warna emas untuk teks Financial Planner */
            letter-spacing: 1px;
        }

        .right-panel {
            padding: 40px;
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .right-panel h2 {
            color: #333;
            margin-bottom: 10px;
            text-align: center;
            font-size: 2em;
        }

        .right-panel p.subtitle {
            color: #777;
            margin-bottom: 30px;
            text-align: center;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 5px;
            color: #555;
            font-size: 0.9em;
        }

        input[type="text"],
        input[type="password"] {
            width: calc(100% - 24px); /* Mengurangi padding */
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 1em;
            box-sizing: border-box;
        }

        button {
            background-color: #007bff; /* Biru terang */
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1.1em;
            width: 100%;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #0056b3;
        }

        .error {
            color: red;
            margin-top: 10px;
            font-size: 0.9em;
            text-align: center;
        }

        .message {
            color: green;
            margin-top: 10px;
            font-size: 0.9em;
            text-align: center;
        }

        .forgot-password {
            text-align: right;
            margin-bottom: 20px;
            font-size: 0.9em;
        }

        .forgot-password a {
            color: #007bff;
            text-decoration: none;
        }

        .forgot-password a:hover {
            text-decoration: underline;
        }

        .social-login-options {
            margin-top: 30px;
            text-align: center;
        }

        .social-login-options p {
            color: #777;
            margin-bottom: 15px;
        }

        .social-buttons {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 25px;
        }

        .social-button {
            background-color: #eee;
            border: none;
            border-radius: 50%;
            width: 45px;
            height: 45px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 1.5em;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.2s ease;
            text-decoration: none;
            color: #555;
        }

        .social-button:hover {
            background-color: #ddd;
            transform: translateY(-2px);
        }

        .auth-link {
            text-align: center;
            font-size: 0.9em;
        }

        .auth-link a {
            color: #007bff;
            text-decoration: none;
            font-weight: bold;
        }

        .auth-link a:hover {
            text-decoration: underline;
        }

        @media (max-width: 768px) {
            .container {
                flex-direction: column;
                width: 95%;
            }
            .left-panel {
                min-width: unset;
                padding: 20px;
            }
            .right-panel {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="left-panel">
            <img src="<%= request.getContextPath() %>/images/financial_planner_logo.png" alt="Financial Planner Logo"> <!-- Pastikan path ini benar -->
            <h2>FINANCIAL PLANNER</h2>
        </div>
        <div class="right-panel">
            <h2>Login your account!</h2>
            <p class="subtitle">Enter your details to log in</p>
            <% if (request.getParameter("registrationSuccess") != null) { %>
                <p class="message">Registrasi berhasil! Silakan login.</p>
            <% } %>
            <% if (request.getAttribute("loginError") != null) { %>
                <p class="error"><%= request.getAttribute("loginError") %></p>
            <% } %>
            <% if (request.getParameter("logout") != null) { %>
                <p class="message">Anda telah logout.</p>
            <% } %>
            <form action="login" method="post">
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" placeholder="Username" required />
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Password" required />
                </div>
                <div class="forgot-password">
                    <a href="#">Forgot password?</a>
                </div>
                <button type="submit">Continue</button>
            </form>

            <div class="social-login-options">
                <p>Sign in with</p>
                <div class="social-buttons">
                    <a href="#" class="social-button google">G</a>
                    <a href="#" class="social-button facebook">f</a>
                    <a href="#" class="social-button apple">&#xF179;</a> <!-- Unicode Apple icon if no image -->
                </div>
                <p class="auth-link">Don't have an account? <a href="registrationForm.jsp">Sign up</a></p>
            </div>
        </div>
    </div>
</body>
</html>
