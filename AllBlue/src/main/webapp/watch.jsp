<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String animeId = request.getParameter("id");
    if (animeId == null) animeId = "1";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Watch | AllBlue</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg-dark: #0b0c10;
            --card-bg: #14161f;
            --input-bg: #1d202c;
            --accent: #f47521;
            --blue-accent: #38bdf8;
            --text-main: #f5f6fa;
            --text-muted: #9aa0b4;
            --border-color: #262a3a;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Outfit', sans-serif; }

        body { background: var(--bg-dark); color: var(--text-main); min-height: 100vh; }

        .navbar {
            background: rgba(15, 17, 25, 0.95);
            border-bottom: 1px solid var(--border-color);
            padding: 14px 32px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .brand { font-size: 1.35rem; font-weight: 800; color: var(--text-main); text-decoration: none; }
        .brand span { color: var(--blue-accent); }

        .back-btn {
            color: var(--text-muted);
            text-decoration: none;
            font-size: 0.92rem;
            font-weight: 600;
        }
        .back-btn:hover { color: var(--accent); }

        .watch-container {
            max-width: 1320px;
            margin: 28px auto;
            padding: 0 28px 50px;
            display: grid;
            grid-template-columns: 2.3fr 1fr;
            gap: 24px;
        }

        /* Video Player Section */
        .player-card {
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 16px;
            overflow: hidden;
        }

        .video-box {
            width: 100%;
            aspect-ratio: 16 / 9;
            background: #000;
        }

        .video-box video {
            width: 100%;
            height: 100%;
            display: block;
        }

        .video-info {
            padding: 20px 24px;
        }

        .ep-label {
            color: var(--accent);
            font-size: 0.85rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .video-info h1 {
            font-size: 1.45rem;
            margin-top: 6px;
        }

        /* Episodes Sidebar */
        .episodes-panel {
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 16px;
            padding: 20px;
            display: flex;
            flex-direction: column;
            max-height: 580px;
        }

        .episodes-panel h2 {
            font-size: 1.15rem;
            margin-bottom: 14px;
            padding-bottom: 10px;
            border-bottom: 1px solid var(--border-color);
        }

        .episode-list {
            display: flex;
            flex-direction: column;
            gap: 10px;
            overflow-y: auto;
        }

        .ep-item {
            padding: 12px 14px;
            border-radius: 10px;
            background: var(--input-bg);
            border: 1px solid var(--border-color);
            cursor: pointer;
            transition: all 0.2s ease;
            text-align: left;
            color: var(--text-main);
        }

        .ep-item:hover {
            border-color: var(--accent);
        }

        .ep-item.active {
            background: rgba(244, 117, 33, 0.16);
            border-color: var(--accent);
        }

        .ep-num {
            font-size: 0.78rem;
            font-weight: 700;
            color: var(--blue-accent);
            margin-bottom: 3px;
        }

        .ep-item.active .ep-num {
            color: var(--accent);
        }

        .ep-name {
            font-size: 0.92rem;
            font-weight: 500;
        }

        @media (max-width: 900px) {
            .watch-container { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="home.jsp" class="brand">All<span>Blue</span></a>
        <a href="home.jsp" class="back-btn">&larr; Back to Home</a>
    </nav>

    <div class="watch-container">
        <!-- Left: Video Player -->
        <div class="player-card">
            <div class="video-box">
                <!-- Episode 1 loads and starts automatically -->
                <video id="animePlayer" controls autoplay muted>
                    <source id="videoSource" src="videos/ep1.mp4" type="video/mp4">
                    Your browser does not support HTML5 video.
                </video>
            </div>
            <div class="video-info">
                <div class="ep-label" id="currentEpLabel">Episode 1</div>
                <h1 id="currentEpTitle">I'm Luffy! The Man Who's Gonna Be King of the Pirates!</h1>
            </div>
        </div>

        <!-- Right: All Episodes List -->
        <aside class="episodes-panel">
            <h2>Episodes</h2>
            <div class="episode-list">
                <!-- Later, generate these buttons with a Java for-loop over your DAO's List<Episode> -->
                <button class="ep-item active" onclick="playEpisode(this, 'videos/ep1.mp4', 'Episode 1', 'I\'m Luffy! The Man Who\'s Gonna Be King of the Pirates!')">
                    <div class="ep-num">EPISODE 1</div>
                    <div class="ep-name">I'm Luffy! The Man Who's Gonna Be King of the Pirates!</div>
                </button>

                <button class="ep-item" onclick="playEpisode(this, 'videos/ep2.mp4', 'Episode 2', 'Enter the Great Swordsman! Pirate Hunter Roronoa Zoro!')">
                    <div class="ep-num">EPISODE 2</div>
                    <div class="ep-name">Enter the Great Swordsman! Pirate Hunter Roronoa Zoro!</div>
                </button>

                <button class="ep-item" onclick="playEpisode(this, 'videos/ep3.mp4', 'Episode 3', 'Morgan versus Luffy! Who\'s the Mysterious Pretty Girl?')">
                    <div class="ep-num">EPISODE 3</div>
                    <div class="ep-name">Morgan versus Luffy! Who's the Mysterious Pretty Girl?</div>
                </button>
            </div>
        </aside>
    </div>

    <script>
        function playEpisode(btn, videoPath, epLabel, epTitle) {
            const player = document.getElementById("animePlayer");
            const source = document.getElementById("videoSource");

            // Update video source and play
            source.src = videoPath;
            player.muted = false;
            player.load();
            player.play();

            // Update title & active highlight
            document.getElementById("currentEpLabel").textContent = epLabel;
            document.getElementById("currentEpTitle").textContent = epTitle;

            document.querySelectorAll(".ep-item").forEach(item => item.classList.remove("active"));
            btn.classList.add("active");
        }
    </script>

</body>
</html>