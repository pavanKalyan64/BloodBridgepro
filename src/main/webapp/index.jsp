<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BloodBridge – Connect. Donate. Save Lives.</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        :root {
            --crimson:      #C0152A;
            --crimson-deep: #8B0E1D;
            --crimson-glow: #E8314A;
            --ivory:        #FAF7F2;
            --charcoal:     #1A1A1A;
            --mid:          #4A4A4A;
            --soft:         #9A9A9A;
            --card-bg:      #FFFFFF;
            --border:       #EDE8E0;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'DM Sans', sans-serif;
            background: var(--ivory);
            color: var(--charcoal);
            overflow-x: hidden;
        }

        /* ── NAVBAR ─────────────────────────────────── */
        .navbar {
            background: rgba(250, 247, 242, 0.92);
            backdrop-filter: blur(16px);
            border-bottom: 1px solid var(--border);
            padding: 0.9rem 0;
            position: sticky;
            top: 0;
            z-index: 1000;
            transition: box-shadow .3s;
        }
        .navbar.scrolled { box-shadow: 0 4px 30px rgba(0,0,0,.08); }

        .navbar-brand {
            font-family: 'Playfair Display', serif;
            font-size: 1.6rem;
            font-weight: 900;
            color: var(--charcoal) !important;
            letter-spacing: -0.5px;
            display: flex;
            align-items: center;
            gap: .45rem;
        }
        .brand-dot {
            width: 10px; height: 10px;
            background: var(--crimson);
            border-radius: 50%;
            display: inline-block;
            animation: pulse 2s infinite;
        }
        @keyframes pulse {
            0%,100% { transform: scale(1); opacity: 1; }
            50%      { transform: scale(1.4); opacity: .7; }
        }

        .nav-link {
            font-size: .875rem;
            font-weight: 500;
            color: var(--mid) !important;
            letter-spacing: .3px;
            padding: .4rem .9rem !important;
            border-radius: 6px;
            transition: color .2s, background .2s;
        }
        .nav-link:hover { color: var(--crimson) !important; background: rgba(192,21,42,.06); }

        .btn-nav-login {
            font-size: .875rem;
            font-weight: 600;
            color: var(--crimson) !important;
            border: 1.5px solid var(--crimson);
            border-radius: 8px;
            padding: .38rem 1.1rem !important;
            transition: background .2s, color .2s;
        }
        .btn-nav-login:hover { background: var(--crimson); color: #fff !important; }

        .btn-nav-register {
            font-size: .875rem;
            font-weight: 600;
            background: var(--crimson) !important;
            color: #fff !important;
            border-radius: 8px;
            padding: .38rem 1.1rem !important;
            border: none;
            transition: background .2s;
        }
        .btn-nav-register:hover { background: var(--crimson-deep) !important; }

        /* ── HERO ────────────────────────────────────── */
        .hero {
            min-height: 92vh;
            display: flex;
            align-items: center;
            position: relative;
            overflow: hidden;
            padding: 5rem 0 4rem;
        }

        .hero-bg-shape {
            position: absolute;
            right: -120px; top: -80px;
            width: 680px; height: 680px;
            background: radial-gradient(circle at 60% 40%, rgba(192,21,42,.12) 0%, transparent 70%);
            border-radius: 50%;
            pointer-events: none;
        }
        .hero-bg-shape2 {
            position: absolute;
            left: -60px; bottom: -100px;
            width: 400px; height: 400px;
            background: radial-gradient(circle, rgba(192,21,42,.07) 0%, transparent 70%);
            border-radius: 50%;
            pointer-events: none;
        }

        .hero-eyebrow {
            display: inline-flex;
            align-items: center;
            gap: .5rem;
            background: rgba(192,21,42,.08);
            color: var(--crimson);
            font-size: .78rem;
            font-weight: 600;
            letter-spacing: 1.2px;
            text-transform: uppercase;
            padding: .35rem .9rem;
            border-radius: 20px;
            margin-bottom: 1.4rem;
        }

        .hero-title {
            font-family: 'Playfair Display', serif;
            font-size: clamp(2.8rem, 6vw, 5rem);
            font-weight: 900;
            line-height: 1.08;
            color: var(--charcoal);
            letter-spacing: -1.5px;
            margin-bottom: 1.4rem;
        }
        .hero-title span {
            color: var(--crimson);
            position: relative;
            display: inline-block;
        }
        .hero-title span::after {
            content: '';
            position: absolute;
            left: 0; bottom: 2px;
            width: 100%; height: 4px;
            background: var(--crimson);
            border-radius: 2px;
            opacity: .25;
        }

        .hero-sub {
            font-size: 1.1rem;
            color: var(--mid);
            line-height: 1.75;
            max-width: 500px;
            margin-bottom: 2.2rem;
            font-weight: 300;
        }

        .btn-hero-primary {
            background: var(--crimson);
            color: #fff;
            font-weight: 600;
            font-size: 1rem;
            padding: .85rem 2rem;
            border-radius: 12px;
            border: none;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: .5rem;
            transition: background .2s, transform .2s, box-shadow .2s;
            box-shadow: 0 6px 24px rgba(192,21,42,.28);
        }
        .btn-hero-primary:hover {
            background: var(--crimson-deep);
            transform: translateY(-2px);
            box-shadow: 0 10px 32px rgba(192,21,42,.36);
            color: #fff;
        }

        .btn-hero-secondary {
            background: transparent;
            color: var(--charcoal);
            font-weight: 600;
            font-size: 1rem;
            padding: .85rem 2rem;
            border-radius: 12px;
            border: 1.5px solid var(--border);
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: .5rem;
            transition: border-color .2s, background .2s;
        }
        .btn-hero-secondary:hover {
            border-color: var(--crimson);
            background: rgba(192,21,42,.04);
            color: var(--crimson);
        }

        .hero-stats {
            display: flex;
            gap: 2.5rem;
            margin-top: 3rem;
            padding-top: 2rem;
            border-top: 1px solid var(--border);
        }
        .hero-stat-num {
            font-family: 'Playfair Display', serif;
            font-size: 2rem;
            font-weight: 900;
            color: var(--crimson);
            line-height: 1;
        }
        .hero-stat-label {
            font-size: .78rem;
            color: var(--soft);
            font-weight: 500;
            letter-spacing: .4px;
            margin-top: .25rem;
        }

        /* hero illustration card */
        .hero-card-wrap {
            position: relative;
            display: flex;
            justify-content: center;
        }
        .hero-main-card {
            background: #fff;
            border-radius: 24px;
            padding: 2rem;
            box-shadow: 0 24px 80px rgba(0,0,0,.10);
            width: 320px;
            position: relative;
            z-index: 2;
            animation: float 5s ease-in-out infinite;
        }
        @keyframes float {
            0%,100% { transform: translateY(0); }
            50%      { transform: translateY(-12px); }
        }
        .hero-card-icon {
            width: 64px; height: 64px;
            background: linear-gradient(135deg, var(--crimson), var(--crimson-glow));
            border-radius: 18px;
            display: flex; align-items: center; justify-content: center;
            font-size: 2rem;
            margin-bottom: 1rem;
            color: #fff;
        }
        .hero-card-title { font-weight: 700; font-size: 1.05rem; margin-bottom: .3rem; }
        .hero-card-sub   { font-size: .82rem; color: var(--soft); margin-bottom: 1rem; }
        .hero-card-badge {
            display: inline-flex; align-items: center; gap: .35rem;
            background: rgba(192,21,42,.08); color: var(--crimson);
            font-size: .75rem; font-weight: 600;
            padding: .3rem .75rem; border-radius: 20px;
        }

        .floating-pill {
            position: absolute;
            background: #fff;
            border-radius: 50px;
            padding: .65rem 1.2rem;
            box-shadow: 0 8px 32px rgba(0,0,0,.10);
            font-size: .8rem;
            font-weight: 600;
            display: flex; align-items: center; gap: .5rem;
            white-space: nowrap;
            z-index: 3;
        }
        .pill-1 { top: -20px; right: -40px; }
        .pill-2 { bottom: 30px; left: -50px; animation: float 6s ease-in-out infinite reverse; }
        .pill-dot { width: 8px; height: 8px; border-radius: 50%; background: var(--crimson); }

        /* ── SEARCH SECTION ──────────────────────────── */
        .search-section {
            background: var(--charcoal);
            padding: 4rem 0;
            position: relative;
            overflow: hidden;
        }
        .search-section::before {
            content: '';
            position: absolute; inset: 0;
            background: url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%23ffffff' fill-opacity='0.02'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E");
            pointer-events: none;
        }

        .search-label {
            font-size: .75rem;
            font-weight: 600;
            letter-spacing: 1.4px;
            text-transform: uppercase;
            color: var(--crimson-glow);
            margin-bottom: 1rem;
        }
        .search-title {
            font-family: 'Playfair Display', serif;
            font-size: 2.4rem;
            font-weight: 900;
            color: #fff;
            margin-bottom: .6rem;
        }
        .search-sub {
            color: rgba(255,255,255,.5);
            font-size: .95rem;
            margin-bottom: 2.5rem;
        }

        .search-card {
            background: rgba(255,255,255,.05);
            border: 1px solid rgba(255,255,255,.1);
            border-radius: 20px;
            padding: 2rem;
        }

        /* ── FIX: labels ── */
        .search-card .form-label {
            color: rgba(255,255,255,.7);
            font-size: .8rem;
            font-weight: 600;
            letter-spacing: .5px;
            text-transform: uppercase;
            margin-bottom: .5rem;
            display: block;
        }

        /* ── FIX: inputs & selects ── */
        .search-card .form-select,
        .search-card .form-control {
            background: rgba(255,255,255,.10);
            border: 1.5px solid rgba(255,255,255,.18);
            color: #ffffff;
            border-radius: 10px;
            padding: .78rem 1rem;
            font-size: .9rem;
            font-family: 'DM Sans', sans-serif;
            width: 100%;
            transition: border-color .2s, background .2s, box-shadow .2s;
            -webkit-appearance: auto;
            appearance: auto;
        }

        /* placeholder text colour */
        .search-card .form-control::placeholder {
            color: rgba(255,255,255,.4);
        }

        /* ── FIX: dropdown options visible on all browsers ── */
        .search-card .form-select option {
            background-color: #2a2a2a;
            color: #ffffff;
        }
        .search-card .form-select option[value=""] {
            color: rgba(255,255,255,.45);
        }
        .search-card .form-select option:disabled {
            color: rgba(255,255,255,.4);
        }

        /* focus */
        .search-card .form-select:focus,
        .search-card .form-control:focus {
            background: rgba(255,255,255,.15);
            border-color: var(--crimson-glow);
            box-shadow: 0 0 0 3px rgba(232,49,74,.25);
            color: #ffffff;
            outline: none;
        }

        /* ── FIX: search button ── */
        .btn-search {
            background: var(--crimson);
            color: #fff;
            font-weight: 700;
            font-size: 1rem;
            padding: .8rem 2rem;
            border-radius: 10px;
            border: none;
            width: 100%;
            cursor: pointer;
            transition: background .2s, transform .15s, box-shadow .2s;
            display: flex; align-items: center; justify-content: center; gap: .5rem;
        }
        .btn-search:hover {
            background: var(--crimson-glow);
            transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(232,49,74,.35);
        }
        .btn-search:active { transform: translateY(0); }

        /* ── HOW IT WORKS ─────────────────────────────── */
        .how-section { padding: 6rem 0; background: var(--ivory); }

        .section-tag {
            font-size: .75rem; font-weight: 700;
            letter-spacing: 1.5px; text-transform: uppercase;
            color: var(--crimson); margin-bottom: .75rem;
        }
        .section-title {
            font-family: 'Playfair Display', serif;
            font-size: clamp(2rem, 4vw, 2.8rem);
            font-weight: 900;
            color: var(--charcoal);
            letter-spacing: -1px;
            margin-bottom: .75rem;
        }
        .section-sub { color: var(--soft); font-size: .95rem; max-width: 500px; }

        .step-card {
            background: var(--card-bg);
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 2rem;
            position: relative;
            overflow: hidden;
            transition: transform .3s, box-shadow .3s;
            height: 100%;
        }
        .step-card:hover { transform: translateY(-6px); box-shadow: 0 20px 60px rgba(0,0,0,.09); }
        .step-card::before {
            content: attr(data-step);
            position: absolute; top: 1.2rem; right: 1.4rem;
            font-family: 'Playfair Display', serif;
            font-size: 4.5rem; font-weight: 900;
            color: rgba(192,21,42,.06);
            line-height: 1;
        }
        .step-icon {
            width: 52px; height: 52px;
            background: rgba(192,21,42,.08);
            border-radius: 14px;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.5rem;
            color: var(--crimson);
            margin-bottom: 1.2rem;
        }
        .step-card h5 { font-weight: 700; font-size: 1.05rem; margin-bottom: .5rem; }
        .step-card p  { font-size: .875rem; color: var(--mid); line-height: 1.65; }

        /* ── BLOOD GROUPS ─────────────────────────────── */
        .blood-section { padding: 5rem 0; background: #fff; }
        .blood-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 1rem;
        }
        @media (max-width: 768px) { .blood-grid { grid-template-columns: repeat(2, 1fr); } }

        .blood-chip {
            background: var(--ivory);
            border: 1px solid var(--border);
            border-radius: 14px;
            padding: 1.4rem;
            text-align: center;
            transition: all .25s;
            cursor: default;
        }
        .blood-chip:hover {
            background: var(--crimson);
            border-color: var(--crimson);
            transform: scale(1.04);
        }
        .blood-chip:hover .btype,
        .blood-chip:hover .blabel { color: #fff; }

        .btype {
            font-family: 'Playfair Display', serif;
            font-size: 1.8rem; font-weight: 900;
            color: var(--crimson);
            line-height: 1; transition: color .25s;
        }
        .blabel {
            font-size: .72rem; font-weight: 600;
            color: var(--soft); letter-spacing: .5px;
            margin-top: .3rem; transition: color .25s;
        }

        /* ── IMPACT BANNER ────────────────────────────── */
        .impact-section {
            background: linear-gradient(135deg, var(--crimson-deep) 0%, var(--crimson) 50%, var(--crimson-glow) 100%);
            padding: 5rem 0;
            position: relative; overflow: hidden;
        }
        .impact-section::after {
            content: '';
            position: absolute;
            width: 500px; height: 500px;
            border-radius: 50%;
            border: 80px solid rgba(255,255,255,.04);
            top: -150px; right: -100px;
            pointer-events: none;
        }
        .impact-stat { text-align: center; color: #fff; padding: 1rem; }
        .impact-num {
            font-family: 'Playfair Display', serif;
            font-size: 3.5rem; font-weight: 900;
            line-height: 1;
        }
        .impact-label { font-size: .85rem; opacity: .7; margin-top: .4rem; letter-spacing: .4px; }

        /* ── FOOTER ────────────────────────────────────── */
        footer {
            background: var(--charcoal);
            color: rgba(255,255,255,.5);
            padding: 3rem 0 2rem;
        }
        .footer-brand {
            font-family: 'Playfair Display', serif;
            font-size: 1.4rem; font-weight: 900;
            color: #fff; margin-bottom: .5rem;
        }
        .footer-link {
            color: rgba(255,255,255,.4);
            text-decoration: none; font-size: .85rem;
            display: block; margin-bottom: .4rem;
            transition: color .2s;
        }
        .footer-link:hover { color: var(--crimson-glow); }
        .footer-divider { border-color: rgba(255,255,255,.08); }
        .footer-col-title {
            color: rgba(255,255,255,.6);
            font-size: .75rem; font-weight: 700;
            letter-spacing: 1.2px; text-transform: uppercase;
            margin-bottom: .9rem;
        }

        /* ── ANIMATIONS ─────────────────────────────────── */
        .fade-up {
            opacity: 0; transform: translateY(30px);
            transition: opacity .6s ease, transform .6s ease;
        }
        .fade-up.visible { opacity: 1; transform: translateY(0); }

        /* ── RESPONSIVE SEARCH ──────────────────────────── */
        @media (max-width: 768px) {
            .search-card { padding: 1.25rem; }
            .btn-search   { margin-top: .5rem; }
        }
    </style>
</head>
<body>

<!-- ═══════════════════════════════════════ NAVBAR -->
<nav class="navbar navbar-expand-lg" id="mainNav">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <span class="brand-dot"></span>BloodBridge
        </a>
        <button class="navbar-toggler border-0" type="button"
                data-bs-toggle="collapse" data-bs-target="#navMenu"
                aria-controls="navMenu" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navMenu">
            <ul class="navbar-nav mx-auto gap-1">
                <li class="nav-item"><a class="nav-link" href="index.jsp"><i class="bi bi-house me-1"></i>Home</a></li>
                <li class="nav-item"><a class="nav-link" href="search.jsp"><i class="bi bi-search me-1"></i>Find Donor</a></li>
                <li class="nav-item"><a class="nav-link" href="register.jsp"><i class="bi bi-heart me-1"></i>Become Donor</a></li>
                <li class="nav-item"><a class="nav-link" href="#how-it-works"><i class="bi bi-info-circle me-1"></i>How It Works</a></li>
            </ul>
            <div class="d-flex gap-2 align-items-center">
                <% if (session.getAttribute("username") != null) { %>
                    <span class="nav-link text-success fw-semibold">
                        <i class="bi bi-person-check-fill me-1"></i><%= session.getAttribute("username") %>
                    </span>
                    <a href="dashboard.jsp" class="btn-nav-register nav-link">Dashboard</a>
                    <a href="logout.jsp"    class="btn-nav-login nav-link">Logout</a>
                <% } else { %>
                    <a href="login.jsp"    class="btn-nav-login nav-link">Login In</a>
                    <a href="register.jsp" class="btn-nav-register nav-link">Register</a>
                <% } %>
            </div>
        </div>
    </div>
</nav>

<!-- ═══════════════════════════════════════ HERO -->
<section class="hero">
    <div class="hero-bg-shape"></div>
    <div class="hero-bg-shape2"></div>
    <div class="container">
        <div class="row align-items-center gy-5">

            <!-- Left col -->
            <div class="col-lg-6 fade-up">
                <div class="hero-eyebrow">
                    <span class="brand-dot" style="animation-delay:.3s"></span>
                    Life-Saving Platform
                </div>
                <h1 class="hero-title">
                    Every Drop<br>
                    of <span>Blood</span><br>
                    Matters.
                </h1>
                <p class="hero-sub">
                    Connect with registered blood donors in your city within minutes.
                    Register as a donor today and become someone's hero tomorrow.
                </p>
                <div class="d-flex flex-wrap gap-3">
                    <a href="register.jsp" class="btn-hero-primary">
                        <i class="bi bi-heart-fill"></i> Become a Donor
                    </a>
                    <a href="search.jsp" class="btn-hero-secondary">
                        <i class="bi bi-search"></i> Find Donor
                    </a>
                </div>
                <div class="hero-stats">
                    <div>
                        <div class="hero-stat-num">500+</div>
                        <div class="hero-stat-label">Registered Donors</div>
                    </div>
                    <div>
                        <div class="hero-stat-num">8</div>
                        <div class="hero-stat-label">Blood Groups</div>
                    </div>
                    <div>
                        <div class="hero-stat-num">50+</div>
                        <div class="hero-stat-label">Cities Covered</div>
                    </div>
                </div>
            </div>

            <!-- Right col – decorative card -->
            <div class="col-lg-6 fade-up" style="transition-delay:.2s">
                <div class="hero-card-wrap">
                    <div class="hero-main-card">
                        <div class="hero-card-icon"><i class="bi bi-droplet-fill"></i></div>
                        <div class="hero-card-title">Donor Match Found</div>
                        <div class="hero-card-sub">Compatible donor available near you</div>
                        <div style="display:flex;gap:.5rem;flex-wrap:wrap;margin-bottom:1rem;">
                            <span style="background:#FFF0F2;color:var(--crimson);font-size:.75rem;font-weight:700;padding:.3rem .7rem;border-radius:8px;">B+</span>
                            <span style="background:#F5F5F5;color:#555;font-size:.75rem;padding:.3rem .7rem;border-radius:8px;">
                                <i class="bi bi-geo-alt"></i> Hyderabad
                            </span>
                        </div>
                        <div class="hero-card-badge">
                            <span class="brand-dot" style="width:6px;height:6px;animation-duration:1.5s;"></span>
                            Available Now
                        </div>
                    </div>
                    <div class="floating-pill pill-1">
                        <span class="pill-dot"></span> 3 donors nearby
                    </div>
                    <div class="floating-pill pill-2">
                        <i class="bi bi-shield-check text-success"></i> Verified Donors
                    </div>
                </div>
            </div>

        </div>
    </div>
</section>

<!-- ═══════════════════════════════════════ SEARCH -->
<section class="search-section" id="find-donor">
    <div class="container">
        <div class="row justify-content-center">

            <!-- Heading -->
            <div class="col-lg-8 text-center mb-4">
                <div class="search-label">Quick Search</div>
                <div class="search-title">Find a Donor Instantly</div>
                <div class="search-sub">Search by blood group and city to find available donors near you.</div>
            </div>

            <!-- Form card -->
            <div class="col-lg-8">
                <div class="search-card">
                    <%-- action="/search" maps to your @WebServlet("/search") servlet --%>
                    <form action="search" method="get" id="donorSearchForm">
                        <div class="row g-3 align-items-end">

                            <!-- Blood Group -->
                            <div class="col-md-5">
                                <label class="form-label" for="bloodGroup">Blood Group</label>
                                <select class="form-select" id="bloodGroup" name="blood" required>
                                    <option value="" disabled selected>Select Blood Group</option>
                                    <option value="A+">A+</option>
                                    <option value="A-">A−</option>
                                    <option value="B+">B+</option>
                                    <option value="B-">B−</option>
                                    <option value="AB+">AB+</option>
                                    <option value="AB-">AB−</option>
                                    <option value="O+">O+</option>
                                    <option value="O-">O−</option>
                                </select>
                            </div>

                            <!-- City -->
                            <div class="col-md-5">
                                <label class="form-label" for="cityInput">City</label>
                                <input
                                    type="text"
                                    class="form-control"
                                    id="cityInput"
                                    name="city"
                                    placeholder="e.g. Hyderabad"
                                    autocomplete="off"
                                    required
                                >
                            </div>

                            <!-- Submit -->
                            <div class="col-md-2">
                                <button type="submit" class="btn-search">
                                    <i class="bi bi-search"></i> Search
                                </button>
                            </div>

                        </div>
                    </form>
                </div>
            </div>

        </div>
    </div>
</section>

<!-- ═══════════════════════════════════════ HOW IT WORKS -->
<section class="how-section" id="how-it-works">
    <div class="container">
        <div class="row align-items-end mb-5">
            <div class="col-lg-6 fade-up">
                <div class="section-tag">Process</div>
                <h2 class="section-title">How BloodBridge Works</h2>
                <p class="section-sub">Three simple steps stand between you and saving a life.</p>
            </div>
            <div class="col-lg-6 text-lg-end fade-up" style="transition-delay:.15s">
                <a href="register.jsp" class="btn-hero-primary">
                    Start Now <i class="bi bi-arrow-right"></i>
                </a>
            </div>
        </div>
        <div class="row g-4">
            <div class="col-md-4 fade-up">
                <div class="step-card" data-step="01">
                    <div class="step-icon"><i class="bi bi-person-plus-fill"></i></div>
                    <h5>Register as Donor</h5>
                    <p>Create your donor profile with your blood group, city, and contact details. It takes less than 2 minutes.</p>
                </div>
            </div>
            <div class="col-md-4 fade-up" style="transition-delay:.1s">
                <div class="step-card" data-step="02">
                    <div class="step-icon"><i class="bi bi-toggle-on"></i></div>
                    <h5>Set Your Availability</h5>
                    <p>Log in anytime to toggle your availability status. Let the community know when you're ready to donate.</p>
                </div>
            </div>
            <div class="col-md-4 fade-up" style="transition-delay:.2s">
                <div class="step-card" data-step="03">
                    <div class="step-icon"><i class="bi bi-telephone-fill"></i></div>
                    <h5>Get Connected</h5>
                    <p>Recipients can find you by blood group and city. Your contact is shared only when you're marked available.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ═══════════════════════════════════════ BLOOD GROUPS -->
<section class="blood-section">
    <div class="container">
        <div class="row align-items-center mb-5">
            <div class="col-lg-6 fade-up">
                <div class="section-tag">Blood Types</div>
                <h2 class="section-title">All Groups Welcome</h2>
                <p class="section-sub">We accept donors of all blood types. Rare types like O− and AB− are especially valuable.</p>
            </div>
        </div>
        <div class="blood-grid fade-up">
            <div class="blood-chip"><div class="btype">A+</div><div class="blabel">Common</div></div>
            <div class="blood-chip"><div class="btype">A−</div><div class="blabel">Rare</div></div>
            <div class="blood-chip"><div class="btype">B+</div><div class="blabel">Common</div></div>
            <div class="blood-chip"><div class="btype">B−</div><div class="blabel">Rare</div></div>
            <div class="blood-chip"><div class="btype">AB+</div><div class="blabel">Universal Recipient</div></div>
            <div class="blood-chip"><div class="btype">AB−</div><div class="blabel">Very Rare</div></div>
            <div class="blood-chip"><div class="btype">O+</div><div class="blabel">Most Common</div></div>
            <div class="blood-chip"><div class="btype">O−</div><div class="blabel">Universal Donor</div></div>
        </div>
    </div>
</section>

<!-- ═══════════════════════════════════════ IMPACT -->
<section class="impact-section">
    <div class="container">
        <div class="row text-center mb-5">
            <div class="col">
                <div style="font-size:.75rem;font-weight:700;letter-spacing:1.5px;text-transform:uppercase;color:rgba(255,255,255,.6);margin-bottom:.5rem;">
                    Our Impact
                </div>
                <div style="font-family:'Playfair Display',serif;font-size:2.5rem;font-weight:900;color:#fff;">
                    Lives Changed, Every Day
                </div>
            </div>
        </div>
        <div class="row g-3">
            <div class="col-md-3 col-6">
                <div class="impact-stat"><div class="impact-num">3×</div><div class="impact-label">Lives per donation</div></div>
            </div>
            <div class="col-md-3 col-6">
                <div class="impact-stat"><div class="impact-num">500+</div><div class="impact-label">Active donors</div></div>
            </div>
            <div class="col-md-3 col-6">
                <div class="impact-stat"><div class="impact-num">50+</div><div class="impact-label">Cities covered</div></div>
            </div>
            <div class="col-md-3 col-6">
                <div class="impact-stat"><div class="impact-num">24/7</div><div class="impact-label">Always available</div></div>
            </div>
        </div>
    </div>
</section>

<!-- ═══════════════════════════════════════ FOOTER -->
<footer>
    <div class="container">
        <div class="row g-4 mb-4">
            <div class="col-lg-4">
                <div class="footer-brand"><span style="color:var(--crimson);">Blood</span>Bridge</div>
                <p style="font-size:.85rem;line-height:1.7;max-width:260px;">
                    Connecting donors and recipients to build a healthier, life-sustaining community.
                </p>
            </div>
            <div class="col-lg-2 col-6">
                <div class="footer-col-title">Navigate</div>
                <a href="index.jsp"    class="footer-link">Home</a>
                <a href="search.jsp"   class="footer-link">Find Donor</a>
                <a href="register.jsp" class="footer-link">Register</a>
                <a href="login.jsp"    class="footer-link">Login In</a>
            </div>
            <div class="col-lg-2 col-6">
                <div class="footer-col-title">Donor</div>
                <a href="dashboard.jsp"           class="footer-link">Dashboard</a>
                <a href="update-availability.jsp" class="footer-link">Availability</a>
                <a href="#how-it-works"            class="footer-link">How It Works</a>
            </div>
            <div class="col-lg-4">
                <div class="footer-col-title">Emergency?</div>
                <p style="font-size:.85rem;margin-bottom:.75rem;">
                    Need blood urgently? Search our donor database 24/7.
                </p>
                <a href="search.jsp" class="btn-hero-primary" style="font-size:.875rem;padding:.65rem 1.4rem;display:inline-flex;">
                    <i class="bi bi-search"></i> Search Donors
                </a>
            </div>
        </div>
        <hr class="footer-divider">
        <div class="d-flex flex-wrap justify-content-between align-items-center pt-2" style="font-size:.8rem;">
            <span>&copy; 2024 BloodBridge. All rights reserved.</span>
            <span>Built with <i class="bi bi-heart-fill" style="color:var(--crimson);font-size:.7rem;"></i> to save lives.</span>
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    /* Navbar scroll shadow */
    const nav = document.getElementById('mainNav');
    window.addEventListener('scroll', () => {
        nav.classList.toggle('scrolled', window.scrollY > 20);
    });

    /* Fade-up on scroll */
    const obs = new IntersectionObserver((entries) => {
        entries.forEach(e => { if (e.isIntersecting) e.target.classList.add('visible'); });
    }, { threshold: 0.12 });
    document.querySelectorAll('.fade-up').forEach(el => obs.observe(el));

    /* ── Search form validation & UX ── */
    const searchForm = document.getElementById('donorSearchForm');
    const bloodSel   = document.getElementById('bloodGroup');
    const cityInput  = document.getElementById('cityInput');

    searchForm.addEventListener('submit', function (e) {
        const blood = bloodSel.value.trim();
        const city  = cityInput.value.trim();

        if (!blood || !city) {
            e.preventDefault();
            if (!blood) bloodSel.style.borderColor   = '#E8314A';
            if (!city)  cityInput.style.borderColor  = '#E8314A';
            return;
        }
        /* normalise city: capitalise first letter of each word */
        cityInput.value = city.replace(/\b\w/g, c => c.toUpperCase());
    });

    /* Reset red border on interaction */
    bloodSel.addEventListener('change', () => bloodSel.style.borderColor  = '');
    cityInput.addEventListener('input',  () => cityInput.style.borderColor = '');
</script>
</body>
</html>
