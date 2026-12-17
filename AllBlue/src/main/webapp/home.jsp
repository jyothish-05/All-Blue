<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Session check: redirect to login if user is not logged in
    String username = (String) session.getAttribute("username");
    if (username == null) {
        // Fallback in case your LoginServlet stored "firstname" instead of "username"
        username = (String) session.getAttribute("firstname");
    }
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String userInitial = username.substring(0, 1).toUpperCase();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home | AllBlue</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg-dark: #0b0c10;
            --nav-bg: rgba(15, 17, 25, 0.92);
            --card-bg: #14161f;
            --card-hover: #1b1e2b;
            --input-bg: #1d202c;
            --accent: #f47521;
            --accent-hover: #ff8c3a;
            --accent-glow: rgba(244, 117, 33, 0.35);
            --blue-accent: #38bdf8;
            --text-main: #f5f6fa;
            --text-muted: #9aa0b4;
            --border-color: #262a3a;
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
            color: var(--text-main);
        }

        /* Top Navigation Bar */
        .navbar {
            position: sticky;
            top: 0;
            z-index: 100;
            background: var(--nav-bg);
            backdrop-filter: blur(12px);
            border-bottom: 1px solid var(--border-color);
            padding: 14px 32px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
        }

        .nav-left {
            display: flex;
            align-items: center;
            gap: 22px;
        }

        /* Logged-in Username Badge at Top Left */
        .user-pill {
            display: flex;
            align-items: center;
            gap: 10px;
            background: var(--input-bg);
            border: 1px solid var(--border-color);
            padding: 6px 14px 6px 6px;
            border-radius: 999px;
        }

        .user-avatar {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--accent), var(--blue-accent));
            color: #fff;
            font-weight: 800;
            font-size: 0.9rem;
            display: grid;
            place-items: center;
        }

        .user-name {
            font-size: 0.92rem;
            font-weight: 600;
            color: var(--text-main);
        }

        .user-name span {
            color: var(--text-muted);
            font-weight: 400;
            margin-right: 4px;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 1.35rem;
            font-weight: 800;
            text-decoration: none;
            color: var(--text-main);
        }

        .brand span {
            color: var(--blue-accent);
        }

        /* Search Bar */
        .search-box {
            flex: 1;
            max-width: 420px;
        }

        .search-box input {
            width: 100%;
            padding: 10px 16px;
            background: var(--input-bg);
            border: 1.5px solid var(--border-color);
            border-radius: 10px;
            color: var(--text-main);
            font-size: 0.92rem;
            outline: none;
            transition: border-color 0.2s ease;
        }

        .search-box input:focus {
            border-color: var(--accent);
        }

        .nav-right {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .nav-link {
            color: var(--text-muted);
            text-decoration: none;
            font-size: 0.92rem;
            font-weight: 500;
            transition: color 0.2s ease;
        }

        .nav-link:hover {
            color: var(--text-main);
        }

        .logout-btn {
            padding: 8px 16px;
            border-radius: 8px;
            background: rgba(255, 71, 87, 0.14);
            border: 1px solid rgba(255, 107, 129, 0.35);
            color: #ff6b81;
            text-decoration: none;
            font-size: 0.88rem;
            font-weight: 600;
            transition: background 0.2s ease;
        }

        .logout-btn:hover {
            background: rgba(255, 71, 87, 0.25);
        }

        /* Main Container */
        .container {
            max-width: 1280px;
            margin: 0 auto;
            padding: 30px 32px 60px;
        }

        /* Featured Hero Banner */
        .hero-banner {
            position: relative;
            border-radius: 20px;
            padding: 44px 40px;
            background: linear-gradient(125deg, #0f1c2e 0%, #171a29 52%, #2e1910 100%);
            border: 1px solid var(--border-color);
            margin-bottom: 36px;
            overflow: hidden;
        }

        .hero-banner::after {
            content: "ALLBLUE";
            position: absolute;
            right: -10px;
            bottom: -24px;
            font-size: 8rem;
            font-weight: 800;
            color: rgba(255, 255, 255, 0.03);
            pointer-events: none;
        }

        .featured-tag {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 999px;
            background: rgba(244, 117, 33, 0.16);
            color: var(--accent);
            font-size: 0.78rem;
            font-weight: 700;
            letter-spacing: 0.6px;
            text-transform: uppercase;
            margin-bottom: 14px;
        }

        .hero-banner h1 {
            font-size: 2.3rem;
            margin-bottom: 10px;
        }

        .hero-banner p {
            max-width: 580px;
            color: var(--text-muted);
            font-size: 0.96rem;
            line-height: 1.6;
            margin-bottom: 22px;
        }

        .hero-actions {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .btn-primary {
            padding: 11px 22px;
            border-radius: 10px;
            background: var(--accent);
            color: #fff;
            text-decoration: none;
            font-weight: 700;
            font-size: 0.94rem;
            transition: background 0.2s ease, transform 0.15s ease;
        }

        .btn-primary:hover {
            background: var(--accent-hover);
            transform: translateY(-1px);
        }

        .btn-secondary {
            padding: 11px 20px;
            border-radius: 10px;
            background: var(--input-bg);
            border: 1px solid var(--border-color);
            color: var(--text-main);
            text-decoration: none;
            font-weight: 600;
            font-size: 0.94rem;
        }

        .btn-secondary:hover {
            border-color: var(--blue-accent);
        }

        /* Section Header & Genre Filters */
        .section-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 16px;
            margin-bottom: 22px;
        }

        .section-bar h2 {
            font-size: 1.5rem;
            font-weight: 700;
        }

        .genre-filters {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .filter-btn {
            padding: 7px 14px;
            border-radius: 999px;
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            color: var(--text-muted);
            font-size: 0.85rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .filter-btn:hover,
        .filter-btn.active {
            background: var(--accent);
            border-color: var(--accent);
            color: #fff;
        }

        /* Available Animes Grid */
        .anime-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            gap: 22px;
        }

        .anime-card {
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 14px;
            overflow: hidden;
            transition: transform 0.2s ease, border-color 0.2s ease, box-shadow 0.2s ease;
            display: flex;
            flex-direction: column;
        }

        .anime-card:hover {
            transform: translateY(-5px);
            border-color: var(--accent);
            box-shadow: 0 14px 30px rgba(0, 0, 0, 0.45);
        }

        .poster {
            height: 260px;
            position: relative;
            display: flex;
            align-items: flex-end;
            padding: 14px;
            background-size: cover;
            background-position: center;
        }

        /* Distinct Poster Gradients (Replace with <img> once you add real thumbnails) */
        .poster-1 { background: linear-gradient(160deg, #1d4ed8, #0f172a 75%); }
        .poster-2 { background: linear-gradient(160deg, #991b1b, #111827 75%); }
        .poster-3 { background: linear-gradient(160deg, #6d28d9, #0f172a 75%); }
        .poster-4 { background: linear-gradient(160deg, #0f766e, #111827 75%); }
        .poster-5 { background: linear-gradient(160deg, #c2410c, #18181b 75%); }
        .poster-6 { background: linear-gradient(160deg, #3730a3, #09090b 75%); }

        .rating-badge {
            position: absolute;
            top: 12px;
            right: 12px;
            background: rgba(11, 12, 16, 0.8);
            border: 1px solid rgba(255, 255, 255, 0.14);
            padding: 4px 9px;
            border-radius: 8px;
            font-size: 0.78rem;
            font-weight: 700;
            color: #fbbf24;
        }

        .ep-badge {
            background: rgba(11, 12, 16, 0.78);
            padding: 4px 10px;
            border-radius: 6px;
            font-size: 0.76rem;
            font-weight: 600;
            color: #e2e8f0;
        }

        .card-body {
            padding: 16px;
            display: flex;
            flex-direction: column;
            flex: 1;
            justify-content: space-between;
            gap: 12px;
        }

        .anime-title {
            font-size: 1.05rem;
            font-weight: 700;
            margin-bottom: 4px;
        }

        .anime-meta {
            font-size: 0.82rem;
            color: var(--text-muted);
        }

        .watch-btn {
            display: block;
            text-align: center;
            padding: 9px;
            border-radius: 8px;
            background: var(--input-bg);
            border: 1px solid var(--border-color);
            color: var(--text-main);
            text-decoration: none;
            font-size: 0.88rem;
            font-weight: 600;
            transition: background 0.2s ease, border-color 0.2s ease;
        }

        .watch-btn:hover {
            background: var(--accent);
            border-color: var(--accent);
            color: #fff;
        }

        @media (max-width: 780px) {
            .navbar {
                flex-wrap: wrap;
                padding: 14px 18px;
            }
            .search-box {
                order: 3;
                max-width: 100%;
                flex-basis: 100%;
            }
            .container {
                padding: 20px 18px 48px;
            }
            .hero-banner {
                padding: 28px 22px;
            }
            .hero-banner h1 {
                font-size: 1.7rem;
            }
        }
    </style>
</head>
<body>

    <!-- Top Navigation Bar -->
    <nav class="navbar">
        <div class="nav-left">
            <!-- Username displayed at Top Left -->
            <div class="user-pill">
                <div class="user-avatar"><%= userInitial %></div>
                <div class="user-name"><span>Hi,</span><%= username %></div>
            </div>

            <a href="home.jsp" class="brand">All<span>Blue</span></a>
        </div>

        <div class="search-box">
            <input type="text" id="searchInput" placeholder="Search anime titles or genres...">
        </div>

        <div class="nav-right">
            <a href="watchlist.jsp" class="nav-link">My Watchlist</a>
            <a href="<%= request.getContextPath() %>/logout" class="logout-btn">Logout</a>
        </div>
    </nav>

    <main class="container">
        <!-- Featured Anime Spotlight -->
        <section class="hero-banner">
            <span class="featured-tag">Featured on AllBlue</span>
            <h1>One Piece: Egghead Arc</h1>
            <p>The Straw Hat crew arrives at the futuristic island of Egghead, home to the genius scientist Dr. Vegapunk, where secrets of the world begin to unfold.</p>
            <div class="hero-actions">
                <a href="watch.jsp?id=1" class="btn-primary">Watch Episode 1</a>
                <a href="watchlist?action=add&animeId=1" class="btn-secondary">+ Add to Watchlist</a>
            </div>
        </section>

        <!-- Available Animes Section -->
        <div class="section-bar">
            <h2>Available Animes</h2>
            <div class="genre-filters">
                <button class="filter-btn active" onclick="filterGenre('all', this)">All</button>
                <button class="filter-btn" onclick="filterGenre('Shonen', this)">Shonen</button>
                <button class="filter-btn" onclick="filterGenre('Action', this)">Action</button>
                <button class="filter-btn" onclick="filterGenre('Fantasy', this)">Fantasy</button>
                <button class="filter-btn" onclick="filterGenre('Seinen', this)">Seinen</button>
            </div>
        </div>

        <section class="anime-grid" id="animeGrid">
            <!-- Sample Anime Cards (Later replace this block with a Java loop over your MySQL animeList) -->
            <article class="anime-card" data-title="one piece" data-genre="Shonen">
                <div class="poster poster-1">
                    <span class="rating-badge">★ 8.9</span>
                    <span class="ep-badge">1120+ Episodes</span>
                </div>
                <div class="card-body">
                    <div>
                        <div class="anime-title">One Piece</div>
                        <div class="anime-meta">Shonen • Adventure • Sub | Dub</div>
                    </div>
                    <a href="WatchController?id=1" class="watch-btn">Watch Now</a>
                </div>
            </article>

            <article class="anime-card" data-title="jujutsu kaisen" data-genre="Action">
                <div class="poster poster-2">
                    <span class="rating-badge">★ 8.7</span>
                    <span class="ep-badge">47 Episodes</span>
                </div>
                <div class="card-body">
                    <div>
                        <div class="anime-title">Jujutsu Kaisen</div>
                        <div class="anime-meta">Action • Supernatural • Sub | Dub</div>
                    </div>
                    <a href="WatchController?id=2" class="watch-btn">Watch Now</a>
                </div>
            </article>

            <article class="anime-card" data-title="black clover" data-genre="Fantasy">
                <div class="poster poster-3">
                    <span class="rating-badge">★ 8.3</span>
                    <span class="ep-badge">170 Episodes</span>
                </div>
                <div class="card-body">
                    <div>
                        <div class="anime-title">Black Clover</div>
                        <div class="anime-meta">Fantasy • Magic • Sub | Dub</div>
                    </div>
                    <a href="watch.jsp?id=3" class="watch-btn">Watch Now</a>
                </div>
            </article>

            <article class="anime-card" data-title="attack on titan" data-genre="Seinen">
                <div class="poster poster-4">
                    <span class="rating-badge">★ 9.1</span>
                    <span class="ep-badge">89 Episodes</span>
                </div>
                <div class="card-body">
                    <div>
                        <div class="anime-title">Attack on Titan</div>
                        <div class="anime-meta">Seinen • Dark Fantasy • Sub | Dub</div>
                    </div>
                    <a href="watch.jsp?id=4" class="watch-btn">Watch Now</a>
                </div>
            </article>

            <article class="anime-card" data-title="demon slayer" data-genre="Shonen">
                <div class="poster poster-5">
                    <span class="rating-badge">★ 8.6</span>
                    <span class="ep-badge">63 Episodes</span>
                </div>
                <div class="card-body">
                    <div>
                        <div class="anime-title">Demon Slayer</div>
                        <div class="anime-meta">Shonen • Action • Sub | Dub</div>
                    </div>
                    <a href="watch.jsp?id=5" class="watch-btn">Watch Now</a>
                </div>
            </article>

            <article class="anime-card" data-title="solo leveling" data-genre="Action">
                <div class="poster poster-6">
                    <span class="rating-badge">★ 8.5</span>
                    <span class="ep-badge">25 Episodes</span>
                </div>
                <div class="card-body">
                    <div>
                        <div class="anime-title">Solo Leveling</div>
                        <div class="anime-meta">Action • Fantasy • Sub | Dub</div>
                    </div>
                    <a href="watch.jsp?id=6" class="watch-btn">Watch Now</a>
                </div>
            </article>
        </section>
    </main>

    <script>
        const searchInput = document.getElementById("searchInput");
        const cards = document.querySelectorAll(".anime-card");
        let activeGenre = "all";

        function applyFilters() {
            const query = searchInput.value.toLowerCase().trim();
            cards.forEach(card => {
                const title = card.dataset.title;
                const genre = card.dataset.genre;
                const matchesSearch = title.includes(query) || genre.toLowerCase().includes(query);
                const matchesGenre = activeGenre === "all" || genre === activeGenre;
                card.style.display = (matchesSearch && matchesGenre) ? "flex" : "none";
            });
        }

        function filterGenre(genre, btn) {
            activeGenre = genre;
            document.querySelectorAll(".filter-btn").forEach(b => b.classList.remove("active"));
            btn.classList.add("active");
            applyFilters();
        }

        searchInput.addEventListener("input", applyFilters);
    </script>

</body>
</html>