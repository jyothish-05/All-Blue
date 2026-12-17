<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Log In | AllBlue</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg-dark: #0b0c10;
            --card-bg: #14161f;
            --input-bg: #1d202c;
            --accent: #f47521;
            --accent-hover: #ff8c3a;
            --accent-glow: rgba(244, 117, 33, 0.35);
            --blue-accent: #38bdf8;
            --text-main: #f5f6fa;
            --text-muted: #9aa0b4;
            --border-color: #2a2e3f;
            --error-bg: rgba(255, 71, 87, 0.12);
            --error-text: #ff6b81;
            --success-bg: rgba(46, 213, 115, 0.12);
            --success-text: #2ed573;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Outfit', sans-serif;
        }

        body {
            min-height: 100vh;
            background-color: var(--bg-dark);
            background-image: 
                radial-gradient(circle at 15% 20%, rgba(56, 189, 248, 0.14), transparent 38%),
                radial-gradient(circle at 85% 80%, rgba(244, 117, 33, 0.16), transparent 40%);
            color: var(--text-main);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px;
        }

        .auth-wrapper {
            width: 100%;
            max-width: 920px;
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 20px;
            overflow: hidden;
            display: grid;
            grid-template-columns: 1fr 1.1fr;
            box-shadow: 0 24px 60px rgba(0, 0, 0, 0.65);
        }

        /* Left AllBlue Banner */
        .hero-panel {
            position: relative;
            padding: 48px 36px;
            background: linear-gradient(155deg, #0f1c2e 0%, #161822 58%, #2b1810 100%);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            border-right: 1px solid var(--border-color);
            overflow: hidden;
        }

        .hero-panel::before {
            content: "アニメ";
            position: absolute;
            top: -10px;
            right: -18px;
            font-size: 9rem;
            font-weight: 800;
            color: rgba(255, 255, 255, 0.03);
            pointer-events: none;
            user-select: none;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 1.55rem;
            font-weight: 800;
            letter-spacing: 0.5px;
        }

        .brand-badge {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            background: var(--accent);
            display: grid;
            place-items: center;
            box-shadow: 0 0 18px var(--accent-glow);
        }

        .brand span {
            color: var(--blue-accent);
        }

        .hero-copy {
            margin: 36px 0;
            position: relative;
            z-index: 1;
        }

        .hero-copy h1 {
            font-size: 2.1rem;
            line-height: 1.2;
            margin-bottom: 14px;
        }

        .hero-copy h1 span {
            color: var(--accent);
        }

        .hero-copy p {
            color: var(--text-muted);
            font-size: 0.96rem;
            line-height: 1.6;
        }

        .perks {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .perks li {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 0.92rem;
            color: #d8dce8;
        }

        .perk-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: var(--blue-accent);
            box-shadow: 0 0 10px var(--blue-accent);
            flex-shrink: 0;
        }

        /* Right Login Form */
        .form-panel {
            padding: 48px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .form-header {
            margin-bottom: 26px;
        }

        .form-header h2 {
            font-size: 1.7rem;
            font-weight: 700;
            margin-bottom: 6px;
        }

        .form-header p {
            color: var(--text-muted);
            font-size: 0.92rem;
        }

        .alert {
            padding: 12px 14px;
            border-radius: 10px;
            font-size: 0.88rem;
            margin-bottom: 18px;
            border: 1px solid transparent;
        }

        .alert-error {
            background: var(--error-bg);
            color: var(--error-text);
            border-color: rgba(255, 107, 129, 0.3);
        }

        .alert-success {
            background: var(--success-bg);
            color: var(--success-text);
            border-color: rgba(46, 213, 115, 0.3);
        }

        .input-group {
            margin-bottom: 18px;
        }

        .input-group label {
            display: block;
            font-size: 0.85rem;
            font-weight: 500;
            color: #cfd4e2;
            margin-bottom: 6px;
        }

        .input-wrapper {
            position: relative;
        }

        .input-group input {
            width: 100%;
            padding: 12px 14px;
            background: var(--input-bg);
            border: 1.5px solid var(--border-color);
            border-radius: 10px;
            color: var(--text-main);
            font-size: 0.95rem;
            outline: none;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }

        .input-group input:focus {
            border-color: var(--accent);
            box-shadow: 0 0 0 3px var(--accent-glow);
        }

        .input-group input::placeholder {
            color: #6c7287;
        }

        .toggle-btn {
            position: absolute;
            right: 12px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: var(--text-muted);
            cursor: pointer;
            font-size: 0.8rem;
            font-weight: 600;
            padding: 4px;
        }

        .toggle-btn:hover {
            color: var(--accent);
        }

        .form-options {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 22px;
            font-size: 0.86rem;
        }

        .remember-me {
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--text-muted);
            cursor: pointer;
        }

        .remember-me input {
            accent-color: var(--accent);
            width: 15px;
            height: 15px;
            cursor: pointer;
        }

        .forgot-link {
            color: var(--blue-accent);
            text-decoration: none;
            font-weight: 500;
        }

        .forgot-link:hover {
            text-decoration: underline;
        }

        .submit-btn {
            width: 100%;
            padding: 13px;
            border: none;
            border-radius: 10px;
            background: var(--accent);
            color: #fff;
            font-size: 1rem;
            font-weight: 700;
            cursor: pointer;
            letter-spacing: 0.3px;
            transition: transform 0.15s ease, background 0.2s ease, box-shadow 0.2s ease;
        }

        .submit-btn:hover {
            background: var(--accent-hover);
            box-shadow: 0 8px 22px var(--accent-glow);
            transform: translateY(-1px);
        }

        .submit-btn:active {
            transform: translateY(0);
        }

        .footer-link {
            text-align: center;
            margin-top: 22px;
            font-size: 0.9rem;
            color: var(--text-muted);
        }

        .footer-link a {
            color: var(--accent);
            text-decoration: none;
            font-weight: 600;
        }

        .footer-link a:hover {
            text-decoration: underline;
        }

        @media (max-width: 780px) {
            .auth-wrapper {
                grid-template-columns: 1fr;
            }
            .hero-panel {
                padding: 32px 24px;
                border-right: none;
                border-bottom: 1px solid var(--border-color);
            }
            .hero-copy {
                margin: 20px 0;
            }
            .form-panel {
                padding: 34px 24px;
            }
        }
    </style>
</head>
<body>

    <div class="auth-wrapper">
        <!-- Left Welcome Banner -->
        <div class="hero-panel">
            <div class="brand">
                <div class="brand-badge">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="#ffffff">
                        <path d="M8 5v14l11-7z"/>
                    </svg>
                </div>
                All<span>Blue</span>
            </div>

            <div class="hero-copy">
                <h1>Welcome Back, <span>Nakama</span>.</h1>
                <p>Log in to continue your watchlist, resume your latest episodes, and dive back into every sea of anime.</p>
            </div>

            <ul class="perks">
                <li><span class="perk-dot"></span> Pick up right where you paused</li>
                <li><span class="perk-dot"></span> Access your saved Watchlist anytime</li>
                <li><span class="perk-dot"></span> New episodes ready to stream</li>
            </ul>
        </div>

        <!-- Right Login Form -->
        <div class="form-panel">
            <div class="form-header">
                <h2>Log In</h2>
                <p>Enter your credentials to continue to AllBlue.</p>
            </div>

            <%-- Servlet Error / Success Feedback --%>
            <%
                String errorMessage = (String) request.getAttribute("errorMessage");
                String successMessage = (String) request.getAttribute("successMessage");
                String registered = request.getParameter("registered");

                if (errorMessage != null && !errorMessage.trim().isEmpty()) {
            %>
                <div class="alert alert-error"><%= errorMessage %></div>
            <%
                } else if (successMessage != null && !successMessage.trim().isEmpty()) {
            %>
                <div class="alert alert-success"><%= successMessage %></div>
            <%
                } else if ("true".equals(registered)) {
            %>
                <div class="alert alert-success">Account created successfully! Please log in.</div>
            <%
                }
            %>

            <form action="loginController" method="post">
                <div class="input-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="you@example.com" required>
                </div>

                <div class="input-group">
                    <label for="password">Password</label>
                    <div class="input-wrapper">
                        <input type="password" id="password" name="password" placeholder="Enter your password" required>
                        <button type="button" class="toggle-btn" onclick="togglePassword('password', this)">Show</button>
                    </div>
                </div>

                <div class="form-options">
                    <label class="remember-me">
                        <input type="checkbox" name="rememberMe" value="true">
                        Remember me
                    </label>
                    <a href="#" class="forgot-link">Forgot password?</a>
                </div>

                <button type="submit" class="submit-btn">Log In</button>
            </form>

            <div class="footer-link">
                New to AllBlue? <a href="index.jsp">Create an account</a>
            </div>
        </div>
    </div>

    <script>
        function togglePassword(inputId, btn) {
            const input = document.getElementById(inputId);
            if (input.type === "password") {
                input.type = "text";
                btn.textContent = "Hide";
            } else {
                input.type = "password";
                btn.textContent = "Show";
            }
        }
    </script>

</body>
</html>