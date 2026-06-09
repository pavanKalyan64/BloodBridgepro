<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Results – BloodBridge</title>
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
            --border:       #EDE8E0;
            --green:        #16a34a;
            --green-light:  #dcfce7;
            --red-light:    #FFF0F2;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'DM Sans', sans-serif;
            background: var(--ivory);
            color: var(--charcoal);
            min-height: 100vh;
        }

        /* ── NAVBAR ───────────────────────────── */
        .navbar {
            background: rgba(250,247,242,.96);
            backdrop-filter: blur(16px);
            border-bottom: 1px solid var(--border);
            padding: .9rem 0;
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 2px 20px rgba(0,0,0,.05);
        }
        .navbar-brand {
            font-family: 'Playfair Display', serif;
            font-size: 1.6rem;
            font-weight: 900;
            color: var(--charcoal) !important;
            letter-spacing: -.5px;
            display: flex;
            align-items: center;
            gap: .45rem;
            text-decoration: none;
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
            padding: .4rem .9rem !important;
            border-radius: 6px;
            text-decoration: none;
            transition: color .2s, background .2s;
            display: inline-flex;
            align-items: center;
            gap: .3rem;
        }
        .nav-link:hover { color: var(--crimson) !important; background: rgba(192,21,42,.06); }
        .btn-nav-cta {
            font-size: .875rem;
            font-weight: 600;
            background: var(--crimson) !important;
            color: #fff !important;
            border-radius: 8px;
            padding: .4rem 1.2rem !important;
            border: none;
            transition: background .2s;
        }
        .btn-nav-cta:hover { background: var(--crimson-deep) !important; }

        /* ── HERO BAR ─────────────────────────── */
        .results-hero {
            background: var(--charcoal);
            padding: 3rem 0 2.5rem;
            position: relative;
            overflow: hidden;
        }
        .results-hero::before {
            content: '';
            position: absolute; inset: 0;
            background: radial-gradient(ellipse at 70% 50%, rgba(192,21,42,.20) 0%, transparent 65%);
            pointer-events: none;
        }
        .hero-tag {
            font-size: .72rem;
            font-weight: 700;
            letter-spacing: 1.4px;
            text-transform: uppercase;
            color: var(--crimson-glow);
            margin-bottom: .6rem;
        }
        .hero-title {
            font-family: 'Playfair Display', serif;
            font-size: clamp(1.9rem, 4vw, 2.8rem);
            font-weight: 900;
            color: #fff;
            letter-spacing: -1px;
            margin-bottom: .8rem;
        }
        .query-pill {
            display: inline-flex;
            align-items: center;
            gap: .4rem;
            background: rgba(255,255,255,.08);
            border: 1px solid rgba(255,255,255,.13);
            color: #fff;
            font-size: .8rem;
            font-weight: 600;
            padding: .35rem .9rem;
            border-radius: 20px;
        }
        .blood-badge {
            background: var(--crimson);
            color: #fff;
            font-weight: 700;
            font-size: .75rem;
            padding: .15rem .55rem;
            border-radius: 6px;
        }

        /* ── SEARCH-AGAIN BAR ─────────────────── */
        .search-bar {
            background: #fff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 1.25rem 1.5rem;
            margin-bottom: 2rem;
            box-shadow: 0 2px 12px rgba(0,0,0,.04);
        }
        .search-bar .form-label {
            font-size: .72rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: .5px;
            color: var(--soft);
            margin-bottom: .35rem;
            display: block;
        }
        .search-bar .form-select,
        .search-bar .form-control {
            border: 1.5px solid var(--border);
            border-radius: 8px;
            padding: .62rem .9rem;
            font-size: .875rem;
            color: var(--charcoal);
            background: #fff;
            transition: border-color .2s, box-shadow .2s;
            font-family: 'DM Sans', sans-serif;
        }
        .search-bar .form-select:focus,
        .search-bar .form-control:focus {
            border-color: var(--crimson);
            box-shadow: 0 0 0 3px rgba(192,21,42,.10);
            outline: none;
        }
        .btn-search-sm {
            background: var(--crimson);
            color: #fff;
            font-weight: 700;
            font-size: .875rem;
            padding: .68rem 1.6rem;
            border-radius: 8px;
            border: none;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: .4rem;
            transition: background .2s, transform .15s;
            white-space: nowrap;
            font-family: 'DM Sans', sans-serif;
        }
        .btn-search-sm:hover { background: var(--crimson-deep); transform: translateY(-1px); }

        /* ── SECTION HEADINGS ─────────────────── */
        .section-heading {
            display: flex;
            align-items: center;
            gap: .75rem;
            margin-bottom: 1.25rem;
            flex-wrap: wrap;
        }
        .section-heading-icon {
            width: 40px; height: 40px;
            border-radius: 11px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.15rem;
            flex-shrink: 0;
        }
        .section-heading-icon.green { background: var(--green-light); color: var(--green); }
        .section-heading-icon.grey  { background: #f0f0f0; color: var(--soft); }

        .section-heading h2 {
            font-family: 'Playfair Display', serif;
            font-size: 1.5rem;
            font-weight: 900;
            letter-spacing: -.5px;
            margin: 0;
        }
        .section-divider {
            border: none;
            border-top: 1.5px solid var(--border);
            margin: 2.8rem 0;
        }

        /* ── COUNT BADGE ──────────────────────── */
        .count-badge {
            display: inline-flex;
            align-items: center;
            gap: .35rem;
            font-size: .78rem;
            font-weight: 700;
            padding: .28rem .85rem;
            border-radius: 20px;
        }
        .count-badge.green { background: var(--green-light); color: var(--green); border: 1px solid rgba(22,163,74,.2); }
        .count-badge.grey  { background: #f0f0f0; color: var(--soft); border: 1px solid #e0e0e0; }

        /* ── DONOR CARD ───────────────────────── */
        .donor-card {
            background: #fff;
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 1.6rem 1.8rem;
            transition: transform .25s, box-shadow .25s;
            position: relative;
            overflow: hidden;
            height: 100%;
            display: flex;
            flex-direction: column;
        }
        .donor-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 18px 50px rgba(0,0,0,.09);
        }
        /* coloured left accent bar */
        .donor-card::before {
            content: '';
            position: absolute;
            top: 0; left: 0;
            width: 4px; height: 100%;
            border-radius: 4px 0 0 4px;
        }
        .donor-card.available::before   { background: linear-gradient(180deg, var(--green), #4ade80); }
        .donor-card.unavailable::before { background: linear-gradient(180deg, #d4d4d4, #e8e8e8); }

        /* Avatar */
        .donor-avatar {
            width: 52px; height: 52px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Playfair Display', serif;
            font-size: 1.3rem;
            font-weight: 900;
            color: #fff;
            flex-shrink: 0;
        }
        .donor-avatar.available   { background: linear-gradient(135deg, var(--green), #4ade80); }
        .donor-avatar.unavailable { background: linear-gradient(135deg, #b0b0b0, #d4d4d4); }

        .donor-name { font-weight: 700; font-size: 1rem; color: var(--charcoal); margin-bottom: .12rem; }
        .donor-name.dim { color: var(--soft); }
        .donor-city { font-size: .8rem; color: var(--soft); display: flex; align-items: center; gap: .3rem; }

        /* Blood type tag */
        .blood-tag {
            font-family: 'Playfair Display', serif;
            font-size: 1rem; font-weight: 900;
            padding: .28rem .75rem;
            border-radius: 8px;
            flex-shrink: 0;
        }
        .blood-tag.available   { background: var(--red-light); color: var(--crimson); border: 1px solid rgba(192,21,42,.15); }
        .blood-tag.unavailable { background: #f4f4f4; color: #bbb; border: 1px solid #e8e8e8; }

        /* Status chip */
        .status-chip {
            display: inline-flex;
            align-items: center;
            gap: .4rem;
            font-size: .74rem;
            font-weight: 700;
            padding: .28rem .8rem;
            border-radius: 20px;
            margin-bottom: .95rem;
        }
        .status-chip.available   { background: var(--green-light); color: var(--green); }
        .status-chip.unavailable { background: #f4f4f4; color: var(--soft); }

        .status-dot {
            width: 7px; height: 7px;
            border-radius: 50%;
            flex-shrink: 0;
        }
        .status-dot.available   { background: var(--green); animation: pulse 2s infinite; }
        .status-dot.unavailable { background: #ccc; }

        /* Detail rows */
        .detail-row {
            display: flex;
            align-items: center;
            gap: .5rem;
            font-size: .84rem;
            color: var(--mid);
            padding: .44rem 0;
            border-bottom: 1px solid var(--border);
        }
        .detail-row:last-child { border-bottom: none; padding-bottom: 0; }
        .detail-icon { font-size: .9rem; width: 18px; flex-shrink: 0; }
        .detail-icon.green { color: var(--green); }
        .detail-icon.soft  { color: #ccc; }

        /* Buttons */
        .btn-call {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: .45rem;
            background: var(--green);
            color: #fff;
            font-weight: 600;
            font-size: .875rem;
            padding: .65rem 1rem;
            border-radius: 10px;
            text-decoration: none;
            transition: background .2s, transform .15s, box-shadow .2s;
            margin-top: auto;
            padding-top: .65rem;
            box-shadow: 0 4px 14px rgba(22,163,74,.25);
            font-family: 'DM Sans', sans-serif;
        }
        .btn-call:hover {
            background: #15803d;
            transform: translateY(-1px);
            box-shadow: 0 6px 18px rgba(22,163,74,.32);
            color: #fff;
        }
        .btn-disabled {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: .45rem;
            background: #f4f4f4;
            color: #bbb;
            font-weight: 600;
            font-size: .875rem;
            padding: .65rem 1rem;
            border-radius: 10px;
            margin-top: auto;
            padding-top: .65rem;
            border: 1px solid #e8e8e8;
            cursor: not-allowed;
            font-family: 'DM Sans', sans-serif;
        }

        /* ── EMPTY STATES ─────────────────────── */
        .empty-box {
            background: #fff;
            border: 1.5px dashed var(--border);
            border-radius: 16px;
            padding: 2.5rem;
            text-align: center;
        }
        .empty-box-icon {
            width: 64px; height: 64px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            margin: 0 auto 1rem;
        }
        .empty-box-icon.green { background: var(--green-light); color: var(--green); }
        .empty-box-icon.grey  { background: #f0f0f0; color: var(--soft); }
        .empty-box h5 { font-weight: 700; font-size: 1rem; margin-bottom: .4rem; color: var(--charcoal); }
        .empty-box p  { font-size: .85rem; color: var(--soft); margin: 0; line-height: 1.6; }

        .full-empty { text-align: center; padding: 5rem 2rem; }
        .full-empty-icon {
            width: 90px; height: 90px;
            background: rgba(192,21,42,.07);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            color: var(--crimson);
            margin: 0 auto 1.5rem;
        }
        .full-empty-title {
            font-family: 'Playfair Display', serif;
            font-size: 1.9rem;
            font-weight: 900;
            color: var(--charcoal);
            margin-bottom: .5rem;
        }
        .full-empty-sub {
            color: var(--soft);
            font-size: .95rem;
            max-width: 380px;
            margin: 0 auto 2rem;
            line-height: 1.7;
        }
        .btn-back {
            display: inline-flex;
            align-items: center;
            gap: .5rem;
            background: var(--crimson);
            color: #fff;
            font-weight: 600;
            font-size: .95rem;
            padding: .75rem 1.8rem;
            border-radius: 12px;
            text-decoration: none;
            transition: background .2s, transform .2s;
            box-shadow: 0 6px 20px rgba(192,21,42,.25);
            font-family: 'DM Sans', sans-serif;
        }
        .btn-back:hover { background: var(--crimson-deep); transform: translateY(-2px); color: #fff; }
        .btn-outline-back {
            display: inline-flex;
            align-items: center;
            gap: .5rem;
            background: transparent;
            color: var(--crimson);
            font-weight: 600;
            font-size: .95rem;
            padding: .73rem 1.8rem;
            border-radius: 12px;
            text-decoration: none;
            border: 1.5px solid var(--crimson);
            transition: all .2s;
            font-family: 'DM Sans', sans-serif;
        }
        .btn-outline-back:hover { background: var(--crimson); color: #fff; }

        /* ── ANIMATIONS ───────────────────────── */
        .fade-in { animation: fadeIn .5s ease both; }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(18px); }
            to   { opacity: 1; transform: translateY(0); }
        }
        .d1 { animation-delay: .05s; }
        .d2 { animation-delay: .10s; }
        .d3 { animation-delay: .15s; }
        .d4 { animation-delay: .20s; }
        .d5 { animation-delay: .25s; }
        .d6 { animation-delay: .30s; }

        /* ── FOOTER ───────────────────────────── */
        .page-footer {
            background: var(--charcoal);
            color: rgba(255,255,255,.4);
            text-align: center;
            padding: 1.6rem;
            font-size: .82rem;
            margin-top: 4rem;
        }
        .page-footer a { color: var(--crimson-glow); text-decoration: none; }
        .page-footer a:hover { text-decoration: underline; }

        /* ── RESPONSIVE ───────────────────────── */
        @media (max-width: 576px) {
            .search-bar { padding: 1rem; }
            .donor-card { padding: 1.2rem 1.2rem; }
            .results-hero { padding: 2rem 0 1.8rem; }
        }
    </style>
</head>
<body>

<%-- ── Java variables from servlet ─────────────────────────────── --%>
<%
    String blood        = (String)  request.getAttribute("blood");
    String city         = (String)  request.getAttribute("city");
    Boolean dbError     = (Boolean) request.getAttribute("dbError");

    @SuppressWarnings("unchecked")
    List<Map<String,String>> available    = (List<Map<String,String>>) request.getAttribute("available");

    @SuppressWarnings("unchecked")
    List<Map<String,String>> notAvailable = (List<Map<String,String>>) request.getAttribute("notAvailable");

    if (blood        == null) blood        = "";
    if (city         == null) city         = "";
    if (available    == null) available    = new ArrayList<>();
    if (notAvailable == null) notAvailable = new ArrayList<>();

    int totalFound = available.size() + notAvailable.size();

    String[] bloodGroups = {"A+","A-","B+","B-","AB+","AB-","O+","O-"};
%>

<!-- ═══════════════════════════════════════ NAVBAR -->
<nav class="navbar navbar-expand-lg">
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
            <div class="d-flex gap-2 align-items-center ms-auto flex-wrap">
                <a href="index.jsp"    class="nav-link"><i class="bi bi-house"></i> Home</a>
                <a href="search.jsp"   class="nav-link"><i class="bi bi-search"></i> Search</a>
                <a href="register.jsp" class="nav-link"><i class="bi bi-person-plus"></i> Register</a>
                <a href="login.jsp"    class="nav-link"><i class="bi bi-box-arrow-in-right"></i> Login</a>
                <a href="register.jsp" class="btn-nav-cta nav-link"><i class="bi bi-heart-fill"></i> Become Donor</a>
            </div>
        </div>
    </div>
</nav>

<!-- ═══════════════════════════════════════ HERO BAR -->
<section class="results-hero">
    <div class="container">
        <div class="hero-tag">Search Results</div>
        <h1 class="hero-title">Donor Results</h1>
        <div class="d-flex flex-wrap gap-2">
            <span class="query-pill">
                <i class="bi bi-droplet-fill" style="color:var(--crimson-glow);"></i>
                Blood Group:&nbsp;<span class="blood-badge"><%= blood.isEmpty() ? "—" : blood %></span>
            </span>
            <span class="query-pill">
                <i class="bi bi-geo-alt-fill"></i>
                <%= city.isEmpty() ? "—" : city %>
            </span>
            <span class="query-pill">
                <i class="bi bi-people-fill"></i>
                <%= totalFound %> donor<%= totalFound != 1 ? "s" : "" %> found
            </span>
        </div>
    </div>
</section>

<!-- ═══════════════════════════════════════ MAIN CONTENT -->
<div class="container py-4">

    <%-- ── Search-again bar ─────────────────────────────────────── --%>
    <div class="search-bar fade-in">
        <form action="search" method="get" class="d-flex flex-wrap gap-3 align-items-end">
            <div>
                <label class="form-label" for="srBlood">Blood Group</label>
                <select class="form-select" id="srBlood" name="blood" style="min-width:135px;" required>
                    <option value="" disabled <%= blood.isEmpty() ? "selected" : "" %>>Select</option>
                    <% for (String g : bloodGroups) { %>
                        <option value="<%= g %>" <%= g.equals(blood) ? "selected" : "" %>><%= g %></option>
                    <% } %>
                </select>
            </div>
            <div style="flex:1; min-width:160px;">
                <label class="form-label" for="srCity">City</label>
                <input type="text" class="form-control" id="srCity" name="city"
                       value="<%= city %>" placeholder="e.g. Hyderabad" required>
            </div>
            <button type="submit" class="btn-search-sm">
                <i class="bi bi-search"></i> Search Again
            </button>
        </form>
    </div>

    <%-- ══════════════════════════════════════════════════
         STATE 1 — DATABASE ERROR
    ═══════════════════════════════════════════════════ --%>
    <% if (dbError != null && dbError) { %>

        <div class="full-empty fade-in">
            <div class="full-empty-icon"><i class="bi bi-exclamation-triangle-fill"></i></div>
            <div class="full-empty-title">Database Error</div>
            <p class="full-empty-sub">
                Could not connect to the database. Please check your connection and try again.
            </p>
            <div class="d-flex flex-wrap gap-3 justify-content-center">
                <a href="javascript:history.back()" class="btn-back">
                    <i class="bi bi-arrow-left"></i> Go Back
                </a>
                <a href="index.jsp" class="btn-outline-back">
                    <i class="bi bi-house"></i> Home
                </a>
            </div>
        </div>

    <%-- ══════════════════════════════════════════════════
         STATE 2 — NO DONORS AT ALL
    ═══════════════════════════════════════════════════ --%>
    <% } else if (totalFound == 0) { %>

        <div class="full-empty fade-in">
            <div class="full-empty-icon"><i class="bi bi-droplet"></i></div>
            <div class="full-empty-title">No Donors Found</div>
            <p class="full-empty-sub">
                We couldn't find any <strong><%= blood %></strong> donors in
                <strong><%= city %></strong>.
                Try a nearby city or a different blood group.
            </p>
            <div class="d-flex flex-wrap gap-3 justify-content-center">
                <a href="javascript:history.back()" class="btn-back">
                    <i class="bi bi-arrow-left"></i> Try Again
                </a>
                <a href="register.jsp" class="btn-outline-back">
                    <i class="bi bi-heart"></i> Become a Donor
                </a>
            </div>
        </div>

    <%-- ══════════════════════════════════════════════════
         STATE 3 — DONORS FOUND
    ═══════════════════════════════════════════════════ --%>
    <% } else { %>

        <!-- ─────────────────────────────────────────────
             SECTION A : AVAILABLE DONORS
        ───────────────────────────────────────────── -->
        <div class="section-heading fade-in">
            <div class="section-heading-icon green">
                <i class="bi bi-check-circle-fill"></i>
            </div>
            <h2 style="color: var(--green);">Available Donors</h2>
            <span class="count-badge green">
                <i class="bi bi-people-fill"></i> <%= available.size() %>
            </span>
        </div>

        <% if (available.isEmpty()) { %>
            <div class="empty-box fade-in mb-2">
                <div class="empty-box-icon grey"><i class="bi bi-calendar-x"></i></div>
                <h5>No one available right now</h5>
                <p>
                    All matching <strong><%= blood %></strong> donors in
                    <strong><%= city %></strong> are currently unavailable.
                    Check the list below or try again later.
                </p>
            </div>

        <% } else { %>
            <div class="row g-4">
                <%
                    int ai = 0;
                    for (Map<String,String> d : available) {
                        ai++;
                        String dName   = d.get("name")        != null ? d.get("name")       : "—";
                        String dBg     = d.get("blood_group") != null ? d.get("blood_group"): blood;
                        String dCity   = d.get("city")        != null ? d.get("city")       : city;
                        String dMobile = d.get("mobile")      != null ? d.get("mobile")     : "—";
                        String dInit   = dName.length() > 0  ? String.valueOf(dName.charAt(0)).toUpperCase() : "?";
                        String dDelay  = "d" + Math.min(ai, 6);
                %>
                <div class="col-md-6 col-lg-4 fade-in <%= dDelay %>">
                    <div class="donor-card available">

                        <%-- Header row --%>
                        <div class="d-flex align-items-center gap-3 mb-2">
                            <div class="donor-avatar available"><%= dInit %></div>
                            <div style="flex:1; min-width:0;">
                                <div class="donor-name"><%= dName %></div>
                                <div class="donor-city">
                                    <i class="bi bi-geo-alt"></i><%= dCity %>
                                </div>
                            </div>
                            <div class="blood-tag available"><%= dBg %></div>
                        </div>

                        <%-- Status chip --%>
                        <div class="status-chip available">
                            <span class="status-dot available"></span>
                            Available to Donate
                        </div>

                        <%-- Detail rows --%>
                        <div class="mb-1">
                            <div class="detail-row">
                                <i class="bi bi-droplet-fill detail-icon green"></i>
                                <span>Blood Group: <strong><%= dBg %></strong></span>
                            </div>
                            <div class="detail-row">
                                <i class="bi bi-geo-alt-fill detail-icon green"></i>
                                <span>City: <strong><%= dCity %></strong></span>
                            </div>
                            <div class="detail-row">
                                <i class="bi bi-telephone-fill detail-icon green"></i>
                                <span>Mobile: <strong><%= dMobile %></strong></span>
                            </div>
                        </div>

                        <%-- Call button --%>
                        <a href="tel:<%= dMobile %>" class="btn-call" style="margin-top:1rem;">
                            <i class="bi bi-telephone-fill"></i> Call Donor
                        </a>

                    </div>
                </div>
                <% } %>
            </div><%-- end row --%>
        <% } %>

        <%-- Divider between sections --%>
        <hr class="section-divider">

        <!-- ─────────────────────────────────────────────
             SECTION B : UNAVAILABLE DONORS
        ───────────────────────────────────────────── -->
        <div class="section-heading fade-in">
            <div class="section-heading-icon grey">
                <i class="bi bi-x-circle-fill"></i>
            </div>
            <h2 style="color: var(--soft);">Unavailable Donors</h2>
            <span class="count-badge grey">
                <i class="bi bi-people"></i> <%= notAvailable.size() %>
            </span>
        </div>
        <p class="text-muted mb-3" style="font-size:.85rem;">
            These donors are registered but not currently available. They may become available soon.
        </p>

        <% if (notAvailable.isEmpty()) { %>
            <div class="empty-box fade-in">
                <div class="empty-box-icon green"><i class="bi bi-emoji-smile"></i></div>
                <h5>All donors are currently available!</h5>
                <p>
                    Great news — every <strong><%= blood %></strong> donor
                    in <strong><%= city %></strong> is available right now.
                </p>
            </div>

        <% } else { %>
            <div class="row g-4">
                <%
                    int ni = 0;
                    for (Map<String,String> d : notAvailable) {
                        ni++;
                        String dName   = d.get("name")        != null ? d.get("name")       : "—";
                        String dBg     = d.get("blood_group") != null ? d.get("blood_group"): blood;
                        String dCity   = d.get("city")        != null ? d.get("city")       : city;
                        String dInit   = dName.length() > 0  ? String.valueOf(dName.charAt(0)).toUpperCase() : "?";
                        String dDelay  = "d" + Math.min(ni, 6);
                %>
                <div class="col-md-6 col-lg-4 fade-in <%= dDelay %>">
                    <div class="donor-card unavailable">

                        <%-- Header row --%>
                        <div class="d-flex align-items-center gap-3 mb-2">
                            <div class="donor-avatar unavailable"><%= dInit %></div>
                            <div style="flex:1; min-width:0;">
                                <div class="donor-name dim"><%= dName %></div>
                                <div class="donor-city">
                                    <i class="bi bi-geo-alt"></i><%= dCity %>
                                </div>
                            </div>
                            <div class="blood-tag unavailable"><%= dBg %></div>
                        </div>

                        <%-- Status chip --%>
                        <div class="status-chip unavailable">
                            <span class="status-dot unavailable"></span>
                            Currently Unavailable
                        </div>

                        <%-- Detail rows (mobile hidden for privacy) --%>
                        <div class="mb-1">
                            <div class="detail-row">
                                <i class="bi bi-droplet detail-icon soft"></i>
                                <span>Blood Group: <strong><%= dBg %></strong></span>
                            </div>
                            <div class="detail-row">
                                <i class="bi bi-geo-alt detail-icon soft"></i>
                                <span>City: <strong><%= dCity %></strong></span>
                            </div>
                            <div class="detail-row">
                                <i class="bi bi-telephone detail-icon soft"></i>
                                <span style="color:var(--soft); font-style:italic;">
                                    Contact hidden while unavailable
                                </span>
                            </div>
                        </div>

                        <%-- Disabled button --%>
                        <div class="btn-disabled" style="margin-top:1rem;">
                            <i class="bi bi-clock"></i> Not Available Now
                        </div>

                    </div>
                </div>
                <% } %>
            </div><%-- end row --%>
        <% } %>

    <% } /* end state 3 */ %>

</div><%-- /container --%>

<!-- ═══════════════════════════════════════ FOOTER -->
<footer class="page-footer">
    &copy; 2024 <a href="index.jsp">BloodBridge</a> &mdash; Saving lives, one drop at a time.
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
