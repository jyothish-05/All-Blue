<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Join AllBlue | Create Account</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg-dark: #0b0c10;
            --card-bg: #14161f;
            --input-bg: #1d202c;
            --accent: #f47521;
            --accent-hover: #ff8c3a;
            --accent-glow: rgba(244, 117, 33, 0.35);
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
                radial-gradient(circle at 15% 20%, rgba(244, 117, 33, 0.16), transparent 35%),
                radial-gradient(circle at 85% 80%, rgba(124, 58, 237, 0.16), transparent 40%);
            color: var(--text-main);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px;
        }

        .auth-wrapper {
            width: 100%;
            max-width: 960px;
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 20px;
            overflow: hidden;
            display: grid;
            grid-template-columns: 1fr 1.15fr;
            box-shadow: 0 24px 60px rgba(0, 0, 0, 0.65);
        }

        /* Left Anime Vibe Banner */
        .hero-panel {
            position: relative;
            padding: 48px 36px;
            background: linear-gradient(155deg, #1a1228 0%, #161822 55%, #2b1810 100%);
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
            font-size: 1.5rem;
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
            color: var(--accent);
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
            background: var(--accent);
            box-shadow: 0 0 10px var(--accent);
            flex-shrink: 0;
        }

        /* Right Registration Form */
        .form-panel {
            padding: 44px 40px;
        }

        .form-header {
            margin-bottom: 24px;
        }

        .form-header h2 {
            font-size: 1.65rem;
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
            margin-bottom: 16px;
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

        .input-group input,
        .input-group select {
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

        .input-group input:focus,
        .input-group select:focus {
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

        .row-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
        }

        .hint-text {
            font-size: 0.8rem;
            margin-top: 6px;
            display: none;
            color: var(--error-text);
        }

        .submit-btn {
            width: 100%;
            margin-top: 8px;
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
            margin-top: 20px;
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
                padding: 32px 24px;
            }
            .row-2 {
                grid-template-columns: 1fr;
                gap: 0;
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
                <h1>Your Next <span>Arc</span> Starts Here.</h1>
                <p>Create your free account to stream subbed &amp; dubbed anime, build your custom watchlist, and pick up right where you left off.</p>
            </div>

            <ul class="perks">
                <li><span class="perk-dot"></span> Save &amp; sync your personal Watchlist</li>
                <li><span class="perk-dot"></span> Track watched episodes effortlessly</li>
                <li><span class="perk-dot"></span> Discover top seasonal &amp; classic shows</li>
            </ul>
        </div>

        <!-- Right Registration Form -->
        <div class="form-panel">
            <div class="form-header">
                <h2>Create Account</h2>
                <p>Join the community in less than a minute.</p>
            </div>

            <%-- Servlet Error / Success Feedback (No JSTL required) --%>
            <%
                String errorMessage = (String) request.getAttribute("errorMessage");
                String successMessage = (String) request.getAttribute("successMessage");
                if (errorMessage != null && !errorMessage.trim().isEmpty()) {
            %>
                <div class="alert alert-error"><%= errorMessage %></div>
            <%
                } else if (successMessage != null && !successMessage.trim().isEmpty()) {
            %>
                <div class="alert alert-success"><%= successMessage %></div>
            <%
                }
            %>

            <form action="CustomerController" method="post" id="registerForm">
                <div class="input-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" placeholder="e.g. GojoSatoru05" required minlength="3" maxlength="25">
                </div>
                
                 <div class="input-group">
                    <label for="username">Firstname</label>
                    <input type="text" id="firstname" name="firstname" placeholder="e.g. Gojo" required minlength="3" maxlength="25">
                </div>
                
                 <div class="input-group">
                    <label for="username">Lastname</label>
                    <input type="text" id="lastname" name="lastname" placeholder="e.g. Satoru" required minlength="1" maxlength="25">
                </div>

                <div class="input-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="you@example.com" required>
                </div>

                <div class="row-2">
                    <div class="input-group">
                        <label for="password">Password</label>
                        <div class="input-wrapper">
                            <input type="password" id="password" name="password" placeholder="Min. 6 characters" required minlength="6">
                            <button type="button" class="toggle-btn" onclick="togglePassword('password', this)">Show</button>
                        </div>
                    </div>

                    <div class="input-group">
                        <label for="confirmPassword">Confirm Password</label>
                        <div class="input-wrapper">
                            <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Re-enter password" required minlength="6">
                            <button type="button" class="toggle-btn" onclick="togglePassword('confirmPassword', this)">Show</button>
                        </div>
                        <div id="matchError" class="hint-text">Passwords do not match.</div>
                    </div>
                </div>

                <div class="input-group">
                    <label for="favoriteGenre">Favorite Anime Genre</label>
                    <select id="favoriteGenre" name="favoriteGenre" required>
                        <option value="" disabled selected>Select your vibe</option>
                        <option value="Shonen">Shonen (Action / Adventure)</option>
                        <option value="Seinen">Seinen (Dark / Psychological)</option>
                        <option value="Isekai">Isekai / Fantasy</option>
                        <option value="Slice of Life">Slice of Life / Romance</option>
                        <option value="Sports">Sports</option>
                        <option value="Sci-Fi">Sci-Fi / Mecha</option>
                    </select>
                </div>

                <button type="submit" class="submit-btn">Start Watching</button>
            </form>

            <div class="footer-link">
                Already have an account? <a href="login.jsp">Log in</a>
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

        const form = document.getElementById("registerForm");
        const password = document.getElementById("password");
        const confirmPassword = document.getElementById("confirmPassword");
        const matchError = document.getElementById("matchError");

        confirmPassword.addEventListener("input", () => {
            if (confirmPassword.value && password.value !== confirmPassword.value) {
                matchError.style.display = "block";
            } else {
                matchError.style.display = "none";
            }
        });

        form.addEventListener("submit", (e) => {
            if (password.value !== confirmPassword.value) {
                e.preventDefault();
                matchError.style.display = "block";
                confirmPassword.focus();
            }
        });
    </script>

</body>
</html>