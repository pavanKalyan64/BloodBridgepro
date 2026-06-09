<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // ── Guard ──────────────────────────────────────────────
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // ── Read session values set by LoginServlet ────────────
    String username     = (String) session.getAttribute("username");
    String email        = (String) session.getAttribute("email");
    String bloodGroup   = (String) session.getAttribute("bloodGroup");
    String city         = (String) session.getAttribute("city");
    String mobile       = (String) session.getAttribute("mobile");
    String availability = (String) session.getAttribute("availability");

    // ── Null safety (shown only if LoginServlet didn't store them) ──
    if (username     == null || username.trim().isEmpty())     username     = "Unknown";
    if (email        == null || email.trim().isEmpty())        email        = "Not provided";
    if (bloodGroup   == null || bloodGroup.trim().isEmpty())   bloodGroup   = "Not set";
    if (city         == null || city.trim().isEmpty())         city         = "Not set";
    if (mobile       == null || mobile.trim().isEmpty())       mobile       = "Not set";
    if (availability == null || availability.trim().isEmpty()) availability = "No";

    boolean isAvailable = availability.equalsIgnoreCase("Yes");

    // ── Toast after availability save ─────────────────────
    String availUpdate = (String) session.getAttribute("availUpdate");
    session.removeAttribute("availUpdate");
    session.removeAttribute("availStatus");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard – BloodBridge</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        :root {
            --crimson:#C0152A; --crimson-deep:#8B0E1D; --crimson-glow:#E8314A;
            --ivory:#FAF7F2; --charcoal:#1A1A1A; --mid:#4A4A4A;
            --soft:#9A9A9A; --border:#EDE8E0;
        }
        * { margin:0; padding:0; box-sizing:border-box; }
        body { font-family:'DM Sans',sans-serif; background:var(--ivory); color:var(--charcoal); }

        /* NAVBAR */
        .navbar { background:rgba(250,247,242,.95); backdrop-filter:blur(16px); border-bottom:1px solid var(--border); padding:.9rem 0; position:sticky; top:0; z-index:100; }
        .navbar-brand { font-family:'Playfair Display',serif; font-size:1.5rem; font-weight:900; color:var(--charcoal)!important; }
        .brand-dot { width:8px;height:8px;background:var(--crimson);border-radius:50%;display:inline-block;animation:pulse 2s infinite;margin-right:4px; }
        @keyframes pulse { 0%,100%{transform:scale(1)}50%{transform:scale(1.4);opacity:.7} }
        .nav-link { font-size:.875rem; font-weight:500; color:var(--mid)!important; border-radius:6px; padding:.4rem .9rem!important; transition:all .2s; }
        .nav-link:hover { color:var(--crimson)!important; background:rgba(192,21,42,.06); }

        /* HERO BANNER */
        .dashboard-hero {
            background:linear-gradient(135deg,var(--charcoal) 0%,#2A1A1A 100%);
            padding:3rem 0 4.5rem; position:relative; overflow:hidden;
        }

        /* ── Moving orbs in hero background ─────────────── */
        .dashboard-hero::before {
            content:''; position:absolute;
            width:500px; height:500px; border-radius:50%;
            background:radial-gradient(circle,rgba(192,21,42,.25) 0%,transparent 65%);
            top:-150px; right:-150px; pointer-events:none;
            animation:orbMove1 8s ease-in-out infinite;
        }
        .dashboard-hero::after {
            content:''; position:absolute;
            width:320px; height:320px; border-radius:50%;
            background:radial-gradient(circle,rgba(192,21,42,.15) 0%,transparent 65%);
            bottom:-80px; left:-80px; pointer-events:none;
            animation:orbMove2 10s ease-in-out 2s infinite;
        }
        @keyframes orbMove1 {
            0%  { transform:translate(0,0) scale(1); }
            33% { transform:translate(-60px,40px) scale(1.1); }
            66% { transform:translate(30px,-50px) scale(.9); }
            100%{ transform:translate(0,0) scale(1); }
        }
        @keyframes orbMove2 {
            0%  { transform:translate(0,0) scale(1); }
            50% { transform:translate(50px,-40px) scale(1.15); }
            100%{ transform:translate(0,0) scale(1); }
        }

        /* ── Floating particles canvas overlay ──────────── */
        #heroCanvas {
            position:absolute; inset:0;
            width:100%; height:100%;
            pointer-events:none; opacity:.45;
        }

        .welcome-badge  { background:rgba(192,21,42,.15); border:1px solid rgba(192,21,42,.3); color:var(--crimson-glow); font-size:.78rem; font-weight:600; letter-spacing:1px; text-transform:uppercase; padding:.35rem .9rem; border-radius:20px; display:inline-block; margin-bottom:1rem;
            animation:badgePop .5s cubic-bezier(.34,1.56,.64,1) .1s both; }
        .welcome-title  { font-family:'Playfair Display',serif; font-size:2.2rem; font-weight:900; color:#fff; margin-bottom:.4rem;
            animation:fadeSlideUp .55s ease .2s both; }
        .welcome-sub    { color:rgba(255,255,255,.45); font-size:.95rem;
            animation:fadeSlideUp .55s ease .3s both; }

        @keyframes badgePop    { from{opacity:0;transform:scale(.7)}  to{opacity:1;transform:scale(1)} }
        @keyframes fadeSlideUp { from{opacity:0;transform:translateY(20px)} to{opacity:1;transform:translateY(0)} }

        /* ── POST EMERGENCY BUTTON — floating + shimmer ── */
        .btn-emergency-wrap {
            position:relative;
            display:inline-block;
            animation:floatIn .7s cubic-bezier(.34,1.56,.64,1) .4s both;
        }
        @keyframes floatIn {
            from { opacity:0; transform:translateY(30px) scale(.85); }
            to   { opacity:1; transform:translateY(0)    scale(1); }
        }

        /* continuous floating up-down */
        .btn-post-emergency {
            display:inline-flex; align-items:center; gap:.6rem;
            background:#fff; color:var(--crimson);
            font-weight:700; font-size:.9rem;
            padding:.78rem 1.6rem; border-radius:14px;
            text-decoration:none;
            border:2px solid rgba(255,255,255,.4);
            position:relative; z-index:2;
            overflow:hidden;
            animation:btnFloat 3s ease-in-out 1s infinite;
            transition:transform .2s, box-shadow .2s, background .2s, color .2s;
        }
        @keyframes btnFloat {
            0%,100% { transform:translateY(0);   box-shadow:0 8px 24px rgba(0,0,0,.18); }
            50%     { transform:translateY(-7px); box-shadow:0 18px 36px rgba(0,0,0,.28); }
        }

        /* shimmer sweep */
        .btn-post-emergency::before {
            content:'';
            position:absolute;
            top:0; left:-80%;
            width:60%; height:100%;
            background:linear-gradient(105deg, transparent 30%, rgba(255,255,255,.55) 50%, transparent 70%);
            transform:skewX(-15deg);
            animation:shimmer 2.8s ease-in-out 1.5s infinite;
        }
        @keyframes shimmer {
            0%,60%,100% { left:-80%; opacity:0; }
            20%         { opacity:1; }
            45%         { left:130%; opacity:0; }
        }

        /* icon spins on hover */
        .btn-post-emergency i {
            display:inline-flex;
            transition:transform .4s cubic-bezier(.34,1.56,.64,1);
        }
        .btn-post-emergency:hover {
            background:var(--crimson); color:#fff;
            border-color:var(--crimson-glow);
            animation:none;   /* stop float on hover */
            transform:translateY(-4px) scale(1.05);
            box-shadow:0 16px 40px rgba(192,21,42,.4);
        }
        .btn-post-emergency:hover i { transform:rotate(90deg) scale(1.2); }

        /* ── MAIN & CARDS ─────────────────────────────── */
        .main-content { padding:0 0 4rem; margin-top:-2.5rem; position:relative; z-index:10; }
        .dash-card { background:#fff; border:1px solid var(--border); border-radius:20px; padding:1.8rem; transition:box-shadow .3s; }
        .dash-card:hover { box-shadow:0 12px 40px rgba(0,0,0,.07); }
        .card-label { font-size:.72rem; font-weight:700; letter-spacing:1.2px; text-transform:uppercase; color:var(--soft); margin-bottom:.4rem; }
        .card-title { font-family:'Playfair Display',serif; font-size:1.3rem; font-weight:700; color:var(--charcoal); margin-bottom:1.4rem; }

        /* PROFILE ROWS */
        .info-row { display:flex; justify-content:space-between; align-items:center; padding:.85rem 0; border-bottom:1px solid var(--border); gap:1rem; }
        .info-row:last-child { border-bottom:none; }
        .info-key { font-size:.82rem; color:var(--soft); font-weight:500; display:flex; align-items:center; gap:.5rem; white-space:nowrap; flex-shrink:0; }
        .info-val { font-size:.9rem; font-weight:600; color:var(--charcoal); text-align:right; word-break:break-all; }
        .blood-badge { background:rgba(192,21,42,.08); color:var(--crimson); font-weight:800; font-size:1rem; padding:.3rem .85rem; border-radius:8px; display:inline-block; }

        /* AVAILABILITY CARD */
        .avail-card { background:linear-gradient(135deg,var(--charcoal),#2d1111); border-radius:20px; padding:2rem; color:#fff; position:relative; overflow:hidden; }
        .avail-card::after { content:''; position:absolute; right:-30px; bottom:-30px; width:160px;height:160px; border-radius:50%; background:rgba(192,21,42,.15); pointer-events:none; }
        .avail-title { font-family:'Playfair Display',serif; font-size:1.25rem; font-weight:700; margin-bottom:.35rem; }
        .avail-sub { font-size:.83rem; color:rgba(255,255,255,.45); margin-bottom:1.6rem; }
        .toggle-wrap { display:flex; align-items:center; gap:1.2rem; background:rgba(255,255,255,.06); border-radius:14px; padding:1rem 1.3rem; border:1px solid rgba(255,255,255,.1); margin-bottom:1rem; }
        .form-check-input.big-toggle { width:52px; height:28px; cursor:pointer; background-color:rgba(255,255,255,.15); border-color:rgba(255,255,255,.2); flex-shrink:0; }
        .form-check-input.big-toggle:checked { background-color:var(--crimson); border-color:var(--crimson); }
        .form-check-input.big-toggle:focus { box-shadow:0 0 0 3px rgba(192,21,42,.25); }
        .toggle-text { font-size:.95rem; font-weight:600; }
        .toggle-sub  { font-size:.78rem; color:rgba(255,255,255,.4); }
        .status-pill { display:inline-flex; align-items:center; gap:.45rem; padding:.32rem .9rem; border-radius:20px; font-size:.78rem; font-weight:700; margin-bottom:1.2rem; }
        .status-pill.available   { background:rgba(34,197,94,.15); color:#16a34a; }
        .status-pill.unavailable { background:rgba(239,68,68,.12);  color:#dc2626; }
        .status-dot { width:7px;height:7px;border-radius:50%;flex-shrink:0; }
        .btn-save { background:var(--crimson); color:#fff; font-weight:700; border:none; border-radius:10px; padding:.7rem 1.8rem; font-size:.9rem; transition:all .2s; display:inline-flex; align-items:center; gap:.5rem; cursor:pointer; }
        .btn-save:hover { background:var(--crimson-glow); transform:translateY(-1px); }

        /* QUICK ACTIONS */
        .quick-card { background:var(--ivory); border:1px solid var(--border); border-radius:14px; padding:1.2rem 1.4rem; text-decoration:none; color:var(--charcoal); transition:all .25s; display:flex; align-items:center; gap:1rem; }
        .quick-card:hover { background:#fff; box-shadow:0 8px 28px rgba(0,0,0,.08); transform:translateY(-2px); color:var(--charcoal); }
        .quick-icon { width:44px;height:44px; border-radius:12px; display:flex; align-items:center; justify-content:center; font-size:1.2rem; flex-shrink:0; }

        /* TOAST */
        .toast-wrap { position:fixed; top:80px; right:1.5rem; z-index:9999; }
        .toast-msg { padding:.85rem 1.4rem; border-radius:12px; font-size:.875rem; font-weight:600; box-shadow:0 8px 30px rgba(0,0,0,.12); display:flex; align-items:center; gap:.6rem; animation:slideToast .4s ease; transition:opacity .5s; }
        @keyframes slideToast { from{opacity:0;transform:translateX(30px)} to{opacity:1;transform:translateX(0)} }
        .toast-success { background:#fff; border:1px solid #bbf7d0; color:#16a34a; }
        .toast-error   { background:#fff; border:1px solid #fecaca; color:#dc2626; }
        .alert-note { background:rgba(192,21,42,.06); border:1px solid rgba(192,21,42,.14); border-radius:12px; padding:1rem 1.2rem; font-size:.83rem; color:var(--crimson-deep); margin-top:.75rem; }
    </style>
</head>
<body>

<!-- ── TOAST ─────────────────────────────────────── -->
<% if ("success".equals(availUpdate)) { %>
<div class="toast-wrap" id="toast">
    <div class="toast-msg toast-success">
        <i class="bi bi-check-circle-fill"></i> Availability updated successfully!
    </div>
</div>
<% } else if ("error".equals(availUpdate)) { %>
<div class="toast-wrap" id="toast">
    <div class="toast-msg toast-error">
        <i class="bi bi-exclamation-circle-fill"></i> Update failed. Please try again.
    </div>
</div>
<% } %>

<!-- ── NAVBAR ────────────────────────────────────── -->
<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="index.jsp"><span class="brand-dot"></span>BloodBridge</a>
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#nav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="nav">
            <ul class="navbar-nav mx-auto gap-1">
                <li class="nav-item"><a class="nav-link" href="index.jsp"><i class="bi bi-house me-1"></i>Home</a></li>
                <li class="nav-item"><a class="nav-link" href="search.jsp"><i class="bi bi-search me-1"></i>Find Donor</a></li>
            </ul>
            <div class="d-flex gap-2 align-items-center">
                <a href="edit-profile.jsp" class="nav-link" style="color:var(--crimson)!important;font-weight:600;" title="Click to edit profile">
                    <i class="bi bi-person-fill me-1"></i><%= username %>
                    <i class="bi bi-pencil-fill ms-1" style="font-size:.65rem;opacity:.7;"></i>
                </a>
                <a href="logout.jsp" class="nav-link" style="border:1.5px solid var(--border);border-radius:8px;">
                    <i class="bi bi-box-arrow-right me-1"></i>Logout
                </a>
            </div>
        </div>
    </div>
</nav>

<!-- ── HERO ──────────────────────────────────────── -->
<div class="dashboard-hero">
    <canvas id="heroCanvas"></canvas>
    <div class="container" style="position:relative;z-index:5;">
        <div class="welcome-badge"><i class="bi bi-droplet-fill me-1"></i>Donor Dashboard</div>
        <div class="d-flex align-items-center justify-content-between flex-wrap gap-3">
            <div>
                <h1 class="welcome-title">
                    Welcome back,
                    <a href="edit-profile.jsp" style="color:#fff;text-decoration:none;border-bottom:2px dashed rgba(255,255,255,.3);padding-bottom:2px;transition:border-color .2s;"
                       onmouseover="this.style.borderColor='rgba(255,255,255,.8)'"
                       onmouseout="this.style.borderColor='rgba(255,255,255,.3)'"
                       title="Click to edit profile">
                        <%= username %>
                    </a> 👋
                </h1>
                <p class="welcome-sub">Manage your donor profile and availability from here.</p>
            </div>
            <div class="btn-emergency-wrap">
                <a href="emergency" class="btn-post-emergency">
                    <i class="bi bi-plus-circle-fill"></i> Post Emergency Request
                </a>
            </div>
        </div>
    </div>
</div>

<!-- ── MAIN ──────────────────────────────────────── -->
<div class="main-content">
    <div class="container">
        <div class="row g-4">

            <!-- LEFT: Availability Toggle -->
            <div class="col-lg-5">
                <div class="avail-card">
                    <div class="avail-title"><i class="bi bi-toggle-on me-2"></i>Donor Availability</div>
                    <div class="avail-sub">Toggle your status so recipients can find you when you're ready.</div>

                    <form action="update-availability" method="post">
                        <div class="toggle-wrap">
                            <div class="form-check form-switch mb-0">
                                <input class="form-check-input big-toggle"
                                       type="checkbox"
                                       id="availToggle"
                                       name="availability"
                                       value="Yes"
                                       <%= isAvailable ? "checked" : "" %>
                                       onchange="updateStatus(this)">
                            </div>
                            <div>
                                <div class="toggle-text" id="toggleText">
                                    <%= isAvailable ? "I'm Available to Donate" : "Not Available Right Now" %>
                                </div>
                                <div class="toggle-sub">Visible to recipients in your city</div>
                            </div>
                        </div>

                        <div id="statusPill" class="status-pill <%= isAvailable ? "available" : "unavailable" %>">
                            <span class="status-dot" style="background:<%= isAvailable ? "#16a34a" : "#dc2626" %>;"></span>
                            <%= isAvailable ? "Currently Available" : "Currently Unavailable" %>
                        </div>

                        <button type="submit" class="btn-save">
                            <i class="bi bi-check2-circle"></i> Save Availability
                        </button>
                    </form>
                </div>

                <div class="alert-note">
                    <i class="bi bi-info-circle me-1"></i>
                    Your mobile is only visible to others when availability is <strong>Yes</strong>.
                </div>
            </div>

            <!-- RIGHT: Profile Info + Quick Actions -->
            <div class="col-lg-7">

                <div class="dash-card mb-4">
                    <div class="card-label">Your Profile</div>
                    <div class="card-title">Donor Information</div>

                    <div class="info-row">
                        <span class="info-key">
                            <i class="bi bi-person-fill" style="color:var(--crimson);font-size:.95rem;"></i>Full Name
                        </span>
                        <span class="info-val"><%= username %></span>
                    </div>

                    <div class="info-row">
                        <span class="info-key">
                            <i class="bi bi-envelope-fill" style="color:var(--crimson);font-size:.95rem;"></i>Email
                        </span>
                        <span class="info-val"><%= email %></span>
                    </div>

                    <div class="info-row">
                        <span class="info-key">
                            <i class="bi bi-droplet-fill" style="color:var(--crimson);font-size:.95rem;"></i>Blood Group
                        </span>
                        <span class="blood-badge"><%= bloodGroup %></span>
                    </div>

                    <div class="info-row">
                        <span class="info-key">
                            <i class="bi bi-geo-alt-fill" style="color:var(--crimson);font-size:.95rem;"></i>City
                        </span>
                        <span class="info-val"><%= city %></span>
                    </div>

                    <div class="info-row">
                        <span class="info-key">
                            <i class="bi bi-telephone-fill" style="color:var(--crimson);font-size:.95rem;"></i>Mobile
                        </span>
                        <span class="info-val"><%= mobile %></span>
                    </div>

                    <div class="info-row">
                        <span class="info-key">
                            <i class="bi bi-activity" style="color:var(--crimson);font-size:.95rem;"></i>Availability
                        </span>
                        <% if (isAvailable) { %>
                        <span class="status-pill available mb-0">
                            <span class="status-dot" style="background:#16a34a;"></span>Available
                        </span>
                        <% } else { %>
                        <span class="status-pill unavailable mb-0">
                            <span class="status-dot" style="background:#dc2626;"></span>Unavailable
                        </span>
                        <% } %>
                    </div>
                </div>

                <!-- Quick Actions -->
                <div class="dash-card">
                    <div class="card-label">Quick Actions</div>
                    <div class="card-title">What would you like to do?</div>
                    <div class="row g-3">
                        <div class="col-6">
                            <a href="search" class="quick-card">
                                <div class="quick-icon" style="background:rgba(192,21,42,.08);color:var(--crimson);"><i class="bi bi-search"></i></div>
                                <div>
                                    <div style="font-weight:600;font-size:.9rem;">Find Donor</div>
                                    <div style="font-size:.78rem;color:var(--soft);">Search blood &amp; city</div>
                                </div>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="donation-history" class="quick-card">
                                <div class="quick-icon" style="background:rgba(139,14,29,.08);color:#8B0E1D;"><i class="bi bi-clock-history"></i></div>
                                <div>
                                    <div style="font-weight:600;font-size:.9rem;">Donation History</div>
                                    <div style="font-size:.78rem;color:var(--soft);">View your records</div>
                                </div>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="index.jsp" class="quick-card">
                                <div class="quick-icon" style="background:rgba(59,130,246,.08);color:#2563eb;"><i class="bi bi-house"></i></div>
                                <div>
                                    <div style="font-weight:600;font-size:.9rem;">Home</div>
                                    <div style="font-size:.78rem;color:var(--soft);">Back to homepage</div>
                                </div>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="logout.jsp" class="quick-card">
                                <div class="quick-icon" style="background:rgba(239,68,68,.08);color:#dc2626;"><i class="bi bi-box-arrow-right"></i></div>
                                <div>
                                    <div style="font-weight:600;font-size:.9rem;">Logout</div>
                                    <div style="font-size:.78rem;color:var(--soft);">Sign out securely</div>
                                </div>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="#" class="quick-card">
                                <div class="quick-icon" style="background:rgba(34,197,94,.08);color:#16a34a;"><i class="bi bi-heart-fill"></i></div>
                                <div>
                                    <div style="font-weight:600;font-size:.9rem;">Donate Again</div>
                                    <div style="font-size:.78rem;color:var(--soft);">Share the gift of life</div>
                                </div>
                            </a>
                        </div>
                    </div>
                </div>

            </div><!-- /col-lg-7 -->
        </div><!-- /row -->

        <!-- ═══ EMERGENCY SECTION ════════════════════════ -->
        <div class="dash-card mt-4">
            <div class="d-flex align-items-center justify-content-between flex-wrap gap-3 mb-3">
                <div>
                    <div class="card-label">Emergency Board</div>
                    <div style="font-family:'Playfair Display',serif;font-size:1.3rem;font-weight:700;">Emergency Blood Requests</div>
                </div>
                <div class="d-flex gap-2 flex-wrap">
                    <a href="emergency" class="quick-card" style="padding:.55rem 1.1rem;font-size:.85rem;">
                        <i class="bi bi-grid" style="color:var(--crimson);"></i> View All Requests
                    </a>
                    <a href="emergency" class="quick-card" style="padding:.55rem 1.1rem;font-size:.85rem;background:var(--crimson);color:#fff;border-color:var(--crimson);">
                        <i class="bi bi-plus-circle-fill"></i> Post New Request
                    </a>
                </div>
            </div>
            <div style="background:rgba(192,21,42,.04);border:1px solid rgba(192,21,42,.12);border-radius:14px;padding:1.4rem;display:flex;align-items:center;gap:1.2rem;">
                <div style="width:52px;height:52px;border-radius:14px;background:linear-gradient(135deg,var(--crimson),var(--crimson-glow));display:flex;align-items:center;justify-content:center;font-size:1.5rem;color:#fff;flex-shrink:0;">
                    <i class="bi bi-heartbeat"></i>
                </div>
                <div>
                    <div style="font-weight:700;margin-bottom:.2rem;">Need blood urgently?</div>
                    <div style="font-size:.85rem;color:var(--soft);">Post an emergency request on the board. Donors matching your blood group and city will be able to see and respond to it.</div>
                </div>
            </div>
        </div>

    </div><!-- /container -->
</div><!-- /main-content -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    /* ── Availability toggle ─────────────────────────── */
    function updateStatus(toggle) {
        const text = document.getElementById('toggleText');
        const pill = document.getElementById('statusPill');
        if (toggle.checked) {
            text.textContent = "I'm Available to Donate";
            pill.className = 'status-pill available';
            pill.innerHTML = '<span class="status-dot" style="background:#16a34a;border-radius:50%;flex-shrink:0;width:7px;height:7px;display:inline-block;"></span> Currently Available';
            toggle.value = 'Yes';
        } else {
            text.textContent = "Not Available Right Now";
            pill.className = 'status-pill unavailable';
            pill.innerHTML = '<span class="status-dot" style="background:#dc2626;border-radius:50%;flex-shrink:0;width:7px;height:7px;display:inline-block;"></span> Currently Unavailable';
            toggle.value = 'No';
        }
    }
    const toast = document.getElementById('toast');
    if (toast) setTimeout(() => toast.style.opacity = '0', 3000);

    /* ── Floating blood-drop particles on hero canvas ── */
    (function() {
        const canvas = document.getElementById('heroCanvas');
        if (!canvas) return;
        const ctx    = canvas.getContext('2d');
        const hero   = canvas.parentElement;

        function resize() {
            canvas.width  = hero.offsetWidth;
            canvas.height = hero.offsetHeight;
        }
        resize();
        window.addEventListener('resize', resize);

        /* Particle definition */
        const TOTAL = 22;
        const particles = Array.from({ length: TOTAL }, () => createParticle(true));

        function createParticle(randomY) {
            const size = 4 + Math.random() * 10;
            return {
                x:      Math.random() * canvas.width,
                y:      randomY ? Math.random() * canvas.height : canvas.height + size,
                size,
                speedX: (Math.random() - .5) * .6,
                speedY: -(0.3 + Math.random() * 0.7),   /* always drift upward */
                opacity: .12 + Math.random() * .22,
                wobble:  Math.random() * Math.PI * 2,
                wobbleSpeed: .01 + Math.random() * .02,
            };
        }

        /* Draw a tiny blood drop shape */
        function drawDrop(x, y, r, alpha) {
            ctx.save();
            ctx.globalAlpha = alpha;
            ctx.fillStyle   = '#E8314A';
            ctx.beginPath();
            /* teardrop: circle bottom + pointed top */
            ctx.arc(x, y, r, 0, Math.PI);
            ctx.bezierCurveTo(x + r, y, x, y - r * 2.2, x, y - r * 2.2);
            ctx.bezierCurveTo(x, y - r * 2.2, x - r, y, x - r, y);
            ctx.fill();
            ctx.restore();
        }

        function animate() {
            ctx.clearRect(0, 0, canvas.width, canvas.height);

            particles.forEach((p, i) => {
                p.wobble += p.wobbleSpeed;
                p.x      += p.speedX + Math.sin(p.wobble) * .4;
                p.y      += p.speedY;

                drawDrop(p.x, p.y, p.size / 2, p.opacity);

                /* reset when it floats off the top */
                if (p.y < -p.size * 3) {
                    particles[i] = createParticle(false);
                }
            });

            requestAnimationFrame(animate);
        }
        animate();
    })();
</script>
</body>
</html>
