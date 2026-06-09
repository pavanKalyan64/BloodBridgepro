<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.util.ArrayList, com.application.model.EmergencyRequest" %>
<%
    Object eListObj = request.getAttribute("emergencyList");
    List<EmergencyRequest> emergencyList = new ArrayList<EmergencyRequest>();
    if (eListObj instanceof List) {
        for (Object o : (List<?>) eListObj) {
            if (o instanceof EmergencyRequest) emergencyList.add((EmergencyRequest) o);
        }
    }
    String filterBlood = (String) request.getAttribute("filterBlood");
    String filterCity  = (String) request.getAttribute("filterCity");
    String loggedUser  = (session != null) ? (String) session.getAttribute("username") : null;
    int    loggedUserId = 0;
    if (session != null && session.getAttribute("userId") != null) {
        loggedUserId = ((Integer) session.getAttribute("userId")).intValue();
    }
    String  donorBlood   = (String)  request.getAttribute("donorBlood");
    boolean autoFiltered = Boolean.TRUE.equals(request.getAttribute("autoFiltered"));

    // Compatibility display: what groups can this donor donate to?
    java.util.Map<String,String[]> donateTo = new java.util.HashMap<>();
    donateTo.put("O-",  new String[]{"O-","O+","A-","A+","B-","B+","AB-","AB+"});
    donateTo.put("O+",  new String[]{"O+","A+","B+","AB+"});
    donateTo.put("A-",  new String[]{"A-","A+","AB-","AB+"});
    donateTo.put("A+",  new String[]{"A+","AB+"});
    donateTo.put("B-",  new String[]{"B-","B+","AB-","AB+"});
    donateTo.put("B+",  new String[]{"B+","AB+"});
    donateTo.put("AB-", new String[]{"AB-","AB+"});
    donateTo.put("AB+", new String[]{"AB+"});
    String[] compatGroups = (donorBlood != null) ? donateTo.get(donorBlood) : null;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Emergency Requests – BloodBridge</title>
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

        /* ── NAVBAR ─────────────────────────────────────────────── */
        .navbar { background:rgba(250,247,242,.96); backdrop-filter:blur(16px); border-bottom:1px solid var(--border); padding:.9rem 0; position:sticky; top:0; z-index:200; }
        .navbar-brand { font-family:'Playfair Display',serif; font-size:1.5rem; font-weight:900; color:var(--charcoal)!important; }
        .brand-dot { width:8px;height:8px;background:var(--crimson);border-radius:50%;display:inline-block;animation:pulse 2s infinite;margin-right:4px; }
        @keyframes pulse { 0%,100%{transform:scale(1)} 50%{transform:scale(1.4);opacity:.7} }
        .nav-link { font-size:.875rem;font-weight:500;color:var(--mid)!important;border-radius:6px;padding:.4rem .9rem!important;transition:all .2s; }
        .nav-link:hover,.nav-link.active { color:var(--crimson)!important;background:rgba(192,21,42,.06); }

        /* ── HERO ───────────────────────────────────────────────── */
        .page-hero {
            background:linear-gradient(135deg,#7f1d1d 0%,#991b1b 40%,var(--crimson) 100%);
            padding:3rem 0 80px;
            position:relative; overflow:hidden;
        }
        .page-hero::before { content:'';position:absolute;right:-60px;top:-60px;width:350px;height:350px;border-radius:50%;background:radial-gradient(circle,rgba(255,255,255,.05) 0%,transparent 70%);pointer-events:none; }
        .page-hero::after  { content:'';position:absolute;left:-80px;bottom:-80px;width:250px;height:250px;border-radius:50%;background:radial-gradient(circle,rgba(0,0,0,.15) 0%,transparent 70%);pointer-events:none; }
        .pulse-badge { display:inline-flex;align-items:center;gap:.5rem;background:rgba(255,255,255,.12);border:1px solid rgba(255,255,255,.2);color:#fff;padding:.35rem .9rem;border-radius:20px;font-size:.78rem;font-weight:600;margin-bottom:1rem; }
        .pulse-dot { width:8px;height:8px;border-radius:50%;background:#fca5a5;animation:pulse 1.5s infinite; }
        .hero-title { font-family:'Playfair Display',serif;font-size:clamp(1.8rem,4vw,2.6rem);font-weight:900;color:#fff;margin-bottom:.4rem; }
        .hero-sub { color:rgba(255,255,255,.55);font-size:.9rem;max-width:540px; }

        /* ── POST FORM CARD ─────────────────────────────────────── */
        .post-card-wrap {
            margin-top:-60px;
            position:relative;
            z-index:30;
            padding-bottom:2rem;
        }
        .post-card {
            background:#fff;
            border:1px solid var(--border);
            border-radius:24px;
            padding:2rem 2.2rem;
            box-shadow:0 20px 60px rgba(0,0,0,.12);
        }
        .post-card-header {
            display:flex;align-items:center;gap:.8rem;
            padding-bottom:1.3rem;
            border-bottom:1px solid var(--border);
            margin-bottom:1.5rem;
        }
        .post-card-icon {
            width:48px;height:48px;border-radius:13px;
            background:linear-gradient(135deg,var(--crimson),var(--crimson-glow));
            display:flex;align-items:center;justify-content:center;
            font-size:1.3rem;color:#fff;flex-shrink:0;
        }
        .post-card-title { font-family:'Playfair Display',serif;font-size:1.2rem;font-weight:700;margin-bottom:.1rem; }
        .post-card-sub { font-size:.8rem;color:var(--soft); }

        .form-label { font-size:.75rem;font-weight:700;letter-spacing:.5px;text-transform:uppercase;color:var(--mid);margin-bottom:.4rem; }
        .form-control,.form-select {
            border:1.5px solid var(--border);border-radius:10px;
            padding:.7rem 1rem;font-size:.88rem;
            transition:border-color .2s,box-shadow .2s;
        }
        .form-control:focus,.form-select:focus {
            border-color:var(--crimson);
            box-shadow:0 0 0 3px rgba(192,21,42,.1);
            outline:none;
        }
        .req-star { color:var(--crimson);margin-left:2px; }

        .btn-submit {
            background:var(--crimson);color:#fff;font-weight:700;font-size:.95rem;
            border:none;border-radius:12px;padding:.8rem 2rem;
            transition:background .2s,transform .15s,box-shadow .2s;
            display:inline-flex;align-items:center;gap:.5rem;
            box-shadow:0 6px 20px rgba(192,21,42,.25);
            white-space:nowrap;
        }
        .btn-submit:hover { background:var(--crimson-deep);transform:translateY(-1px);box-shadow:0 10px 28px rgba(192,21,42,.32); }

        /* ── REQUESTS LIST ──────────────────────────────────────── */
        .requests-section { padding:0 0 4rem; }

        .section-row { display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:1rem;margin-bottom:1.2rem; }
        .section-heading { font-family:'Playfair Display',serif;font-size:1.5rem;font-weight:900;color:var(--charcoal); }

        .filter-wrap { display:flex;gap:.65rem;flex-wrap:wrap;align-items:center; }
        .filter-select,.filter-input { border:1.5px solid var(--border);border-radius:10px;padding:.52rem .9rem;font-size:.84rem;background:#fff;transition:border-color .2s; }
        .filter-select:focus,.filter-input:focus { border-color:var(--crimson);outline:none; }
        .btn-filter { background:var(--charcoal);color:#fff;font-weight:600;border:none;border-radius:10px;padding:.52rem 1.2rem;font-size:.84rem;transition:background .2s;display:inline-flex;align-items:center;gap:.35rem; }
        .btn-filter:hover { background:#333; }
        .btn-clear  { background:transparent;color:var(--soft);border:1.5px solid var(--border);border-radius:10px;padding:.52rem .85rem;font-size:.84rem;text-decoration:none;transition:all .2s;display:inline-flex;align-items:center;gap:.3rem; }
        .btn-clear:hover { border-color:var(--crimson);color:var(--crimson); }

        .result-meta { font-size:.84rem;color:var(--soft);margin-bottom:1.2rem; }
        .result-meta strong { color:var(--charcoal); }

        /* ── EMERGENCY CARD ─────────────────────────────────────── */
        .e-card {
            background:#fff;border:1px solid var(--border);border-radius:18px;
            padding:1.5rem;transition:all .3s;overflow:hidden;
            animation:cardIn .4s ease both;
        }
        @keyframes cardIn { from{opacity:0;transform:translateY(14px)} to{opacity:1;transform:translateY(0)} }
        .e-card:nth-child(2){animation-delay:.07s}
        .e-card:nth-child(3){animation-delay:.13s}
        .e-card:nth-child(4){animation-delay:.18s}
        .e-card:nth-child(n+5){animation-delay:.22s}
        .e-card:hover { transform:translateY(-4px);box-shadow:0 16px 50px rgba(0,0,0,.09); }

        .accent-critical { border-left:4px solid #b91c1c !important; }
        .accent-high     { border-left:4px solid #ea580c !important; }
        .accent-medium   { border-left:4px solid #ca8a04 !important; }
        .accent-low      { border-left:4px solid #16a34a !important; }
        .accent-default  { border-left:4px solid var(--crimson) !important; }

        .e-blood {
            width:52px;height:52px;border-radius:14px;
            background:linear-gradient(135deg,var(--crimson),var(--crimson-glow));
            display:flex;align-items:center;justify-content:center;
            font-family:'Playfair Display',serif;font-size:1.05rem;font-weight:900;
            color:#fff;flex-shrink:0;
        }
        .e-patient  { font-weight:700;font-size:.97rem; }
        .e-hospital { font-size:.8rem;color:var(--soft);margin-top:.15rem; }

        .urgency-badge { font-size:.7rem;font-weight:700;padding:.25rem .7rem;border-radius:20px;display:inline-flex;align-items:center;gap:.3rem;text-transform:uppercase;letter-spacing:.4px; }
        .urgency-critical { background:#fef2f2;color:#b91c1c;border:1px solid #fecaca; }
        .urgency-high     { background:#fff7ed;color:#c2410c;border:1px solid #fed7aa; }
        .urgency-medium   { background:#fefce8;color:#a16207;border:1px solid #fef08a; }
        .urgency-low      { background:#f0fdf4;color:#15803d;border:1px solid #bbf7d0; }

        .status-tag { font-size:.7rem;font-weight:700;padding:.22rem .65rem;border-radius:20px;display:inline-flex;align-items:center;gap:.28rem; }
        .tag-open      { background:rgba(239,68,68,.1);color:#dc2626; }
        .tag-fulfilled { background:rgba(34,197,94,.1);color:#16a34a; }
        .tag-cancelled { background:rgba(156,163,175,.12);color:#6b7280; }

        .e-detail { display:flex;align-items:center;gap:.4rem;font-size:.82rem;color:var(--mid); }
        .e-detail i { color:var(--crimson);font-size:.82rem; }
        .units-badge { background:rgba(234,88,12,.1);color:#ea580c;font-weight:700;font-size:.78rem;padding:.22rem .65rem;border-radius:8px;display:inline-flex;align-items:center;gap:.28rem; }

        .divider-thin { border-top:1px solid var(--border);margin:.85rem 0; }

        .btn-status { font-size:.76rem;font-weight:600;border-radius:8px;padding:.36rem .85rem;border:none;cursor:pointer;transition:all .2s; }
        .btn-fulfill { background:rgba(34,197,94,.1);color:#16a34a; }
        .btn-fulfill:hover { background:#16a34a;color:#fff; }
        .btn-cancel  { background:rgba(239,68,68,.08);color:#dc2626; }
        .btn-cancel:hover  { background:#dc2626;color:#fff; }

        /* ── EMPTY STATE ─────────────────────────────────────────── */
        .empty-state { text-align:center;padding:3.5rem 2rem;background:#fff;border-radius:18px;border:1px solid var(--border); }
        .empty-icon  { font-size:3rem;color:var(--border);margin-bottom:.8rem; }
        .empty-title { font-family:'Playfair Display',serif;font-size:1.3rem;font-weight:700;margin-bottom:.4rem; }
        .empty-sub   { color:var(--soft);font-size:.875rem; }

        /* ── TOAST ───────────────────────────────────────────────── */
        .top-toast { position:fixed;top:80px;right:1.5rem;z-index:9999; }
        .toast-msg { padding:.85rem 1.4rem;border-radius:12px;font-size:.875rem;font-weight:600;box-shadow:0 8px 30px rgba(0,0,0,.12);display:flex;align-items:center;gap:.6rem;animation:slideT .4s ease;transition:opacity .5s; }
        @keyframes slideT { from{opacity:0;transform:translateX(30px)} to{opacity:1;transform:translateX(0)} }
        .toast-success { background:#fff;border:1px solid #bbf7d0;color:#16a34a; }
        .toast-error   { background:#fff;border:1px solid #fecaca;color:#dc2626; }
    </style>
</head>
<body>

<!-- ═══ TOAST ═══════════════════════════════════════════════ -->
<% if ("1".equals(request.getParameter("success"))) { %>
<div class="top-toast" id="toast">
    <div class="toast-msg toast-success">
        <i class="bi bi-check-circle-fill"></i> Emergency request posted successfully!
    </div>
</div>
<% } else if ("1".equals(request.getParameter("fulfilled"))) { %>
<div class="top-toast" id="toast">
    <div class="toast-msg toast-success">
        <i class="bi bi-heart-fill"></i> Request fulfilled! Donation history updated automatically.
    </div>
</div>
<% } else if ("1".equals(request.getParameter("error"))) { %>
<div class="top-toast" id="toast">
    <div class="toast-msg toast-error">
        <i class="bi bi-exclamation-circle-fill"></i> Failed to post. Please try again.
    </div>
</div>
<% } %>

<!-- ═══ NAVBAR ════════════════════════════════════════════════ -->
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
                <li class="nav-item"><a class="nav-link active" href="emergency"><i class="bi bi-heartbeat me-1"></i>Emergency</a></li>
                <li class="nav-item"><a class="nav-link" href="register.jsp"><i class="bi bi-heart me-1"></i>Become Donor</a></li>
            </ul>
            <div class="d-flex gap-2 align-items-center">
                <% if (loggedUser != null) { %>
                <a href="dashboard.jsp" class="nav-link" style="color:var(--crimson)!important;font-weight:600;">
                    <i class="bi bi-person-fill me-1"></i><%= loggedUser %>
                </a>
                <a href="logout.jsp" class="nav-link" style="border:1.5px solid var(--border);border-radius:8px;">Logout</a>
                <% } else { %>
                <a href="login.jsp"    class="nav-link" style="border:1.5px solid var(--border);border-radius:8px;">Sign In</a>
                <a href="register.jsp" class="nav-link" style="background:var(--crimson);color:#fff!important;border-radius:8px;font-weight:600;">Register</a>
                <% } %>
            </div>
        </div>
    </div>
</nav>

<!-- ═══ HERO ══════════════════════════════════════════════════ -->
<div class="page-hero">
    <div class="container">
        <div class="pulse-badge"><span class="pulse-dot"></span>Live Emergency Board</div>
        <h1 class="hero-title">Emergency Blood Requests</h1>
        <p class="hero-sub">Post a request below — it appears on the board instantly and donors can respond.</p>
    </div>
</div>

<!-- ═══ POST FORM — FLOATS OUT OF HERO ════════════════════════ -->
<div class="post-card-wrap">
    <div class="container">
        <div class="post-card">
            <div class="post-card-header">
                <div class="post-card-icon"><i class="bi bi-plus-circle-fill"></i></div>
                <div>
                    <div class="post-card-title">Post an Emergency Request</div>
                    <div class="post-card-sub">Fill in all fields — your request will be visible to donors immediately.</div>
                </div>
            </div>

            <form action="emergency" method="post">
                <div class="row g-3">

                    <div class="col-md-4 col-sm-6">
                        <label class="form-label">Patient Name <span class="req-star">*</span></label>
                        <input type="text" class="form-control" name="patientName"
                               placeholder="Full name of patient" required>
                    </div>

                    <div class="col-md-2 col-sm-6">
                        <label class="form-label">Blood Group <span class="req-star">*</span></label>
                        <select class="form-select" name="blood" required>
                            <option value="" disabled selected>Select</option>
                            <% for (String g : new String[]{"A+","A-","B+","B-","AB+","AB-","O+","O-"}) { %>
                            <option value="<%= g %>"><%= g %></option>
                            <% } %>
                        </select>
                    </div>

                    <div class="col-md-3 col-sm-6">
                        <label class="form-label">Hospital <span class="req-star">*</span></label>
                        <input type="text" class="form-control" name="hospital"
                               placeholder="Hospital name" required>
                    </div>

                    <div class="col-md-3 col-sm-6">
                        <label class="form-label">City <span class="req-star">*</span></label>
                        <input type="text" class="form-control" name="city"
                               placeholder="City" required>
                    </div>

                    <div class="col-md-3 col-sm-6">
                        <label class="form-label">Urgency Level <span class="req-star">*</span></label>
                        <select class="form-select" name="urgencyLevel" required>
                            <option value="" disabled selected>Select urgency</option>
                            <option value="Critical">🔴 Critical — Immediate</option>
                            <option value="High">🟠 High — Within hours</option>
                            <option value="Medium">🟡 Medium — Within a day</option>
                            <option value="Low">🟢 Low — Within a few days</option>
                        </select>
                    </div>

                    <div class="col-md-2 col-sm-6">
                        <label class="form-label">Units Needed <span class="req-star">*</span></label>
                        <input type="number" class="form-control" name="units"
                               value="1" min="1" max="10" required>
                    </div>

                    <div class="col-md-auto d-flex align-items-end">
                        <button type="submit" class="btn-submit">
                            <i class="bi bi-send-fill"></i> Post Request
                        </button>
                    </div>

                </div>
            </form>
        </div>
    </div>
</div>

<!-- ═══ OPEN REQUESTS LIST ════════════════════════════════════ -->
<div class="requests-section">
    <div class="container">

        <!-- COMPATIBILITY BANNER — shown only when logged-in donor is auto-filtered -->
        <% if (autoFiltered && donorBlood != null && compatGroups != null) { %>
        <div style="background:linear-gradient(135deg,rgba(192,21,42,.08),rgba(192,21,42,.03));border:1px solid rgba(192,21,42,.18);border-radius:16px;padding:1.2rem 1.6rem;margin-bottom:1.5rem;">
            <div class="d-flex align-items-start gap-3 flex-wrap">
                <div style="width:48px;height:48px;border-radius:12px;background:linear-gradient(135deg,var(--crimson),var(--crimson-glow));display:flex;align-items:center;justify-content:center;font-family:'Playfair Display',serif;font-size:.95rem;font-weight:900;color:#fff;flex-shrink:0;">
                    <%= donorBlood %>
                </div>
                <div class="flex-grow-1">
                    <div style="font-weight:700;font-size:.92rem;color:var(--charcoal);margin-bottom:.5rem;">
                        <i class="bi bi-droplet-fill me-1" style="color:var(--crimson);"></i>
                        Your blood group is <strong style="color:var(--crimson);"><%= donorBlood %></strong>
                        &nbsp;— showing only requests you are compatible to donate for
                    </div>
                    <div style="display:flex;gap:.4rem;flex-wrap:wrap;align-items:center;">
                        <span style="font-size:.72rem;color:var(--soft);font-weight:700;text-transform:uppercase;letter-spacing:.5px;margin-right:.2rem;">
                            <i class="bi bi-heart-fill me-1" style="color:var(--crimson);"></i>Can donate to:
                        </span>
                        <% for (String g : compatGroups) {
                               boolean isSelf = g.equals(donorBlood); %>
                        <span style="background:<%= isSelf ? "var(--crimson)" : "rgba(192,21,42,.1)" %>;color:<%= isSelf ? "#fff" : "var(--crimson)" %>;font-weight:800;font-size:.78rem;padding:.25rem .7rem;border-radius:8px;">
                            <%= g %><%= isSelf ? " ★" : "" %>
                        </span>
                        <% } %>
                    </div>
                </div>
                <a href="emergency?blood=all" style="font-size:.78rem;color:var(--soft);text-decoration:none;border:1px solid var(--border);border-radius:8px;padding:.3rem .7rem;white-space:nowrap;align-self:center;transition:all .2s;"
                   onmouseover="this.style.color='var(--crimson)';this.style.borderColor='var(--crimson)'"
                   onmouseout="this.style.color='var(--soft)';this.style.borderColor='var(--border)'">
                    <i class="bi bi-grid me-1"></i>Show all groups
                </a>
            </div>
        </div>
        <% } %>

        <!-- Heading + Filter -->
        <div class="section-row">
            <div class="section-heading">
                <i class="bi bi-heartbeat me-2" style="color:var(--crimson);font-size:1.3rem;vertical-align:middle;"></i>
                Open Requests
            </div>
            <form action="emergency" method="get" class="filter-wrap">
                <select class="filter-select" name="blood">
                    <option value="">All Blood Groups</option>
                    <% for (String g : new String[]{"A+","A-","B+","B-","AB+","AB-","O+","O-"}) { %>
                    <option value="<%= g %>" <%= g.equals(filterBlood) ? "selected":"" %>><%= g %></option>
                    <% } %>
                </select>
                <input type="text" class="filter-input" name="city"
                       value="<%= filterCity != null ? filterCity : "" %>"
                       placeholder="Filter by city...">
                <button type="submit" class="btn-filter"><i class="bi bi-funnel"></i> Filter</button>
                <a href="emergency" class="btn-clear"><i class="bi bi-x"></i> Clear</a>
            </form>
        </div>

        <!-- Count -->
        <div class="result-meta">
            <i class="bi bi-exclamation-circle-fill me-1" style="color:var(--crimson);"></i>
            <strong><%= emergencyList != null ? emergencyList.size() : 0 %></strong>
            open request<%= (emergencyList == null || emergencyList.size() != 1) ? "s" : "" %>
            <% if ((filterBlood != null && !filterBlood.isEmpty()) || (filterCity != null && !filterCity.isEmpty())) { %>
            &nbsp;·&nbsp; filtered &nbsp;<a href="emergency" style="color:var(--crimson);font-size:.8rem;">Clear</a>
            <% } %>
            &nbsp;·&nbsp; <span>sorted by urgency</span>
        </div>

        <!-- Cards -->
        <% if (emergencyList == null || emergencyList.isEmpty()) { %>
        <div class="empty-state">
            <div class="empty-icon"><i class="bi bi-heart"></i></div>
            <div class="empty-title">No Open Requests Right Now</div>
            <div class="empty-sub">
                <% if ((filterBlood != null && !filterBlood.isEmpty()) || (filterCity != null && !filterCity.isEmpty())) { %>
                    No requests match your filter. <a href="emergency" style="color:var(--crimson);">Clear filters</a>
                <% } else { %>
                    No emergency requests at the moment. Use the form above to post one.
                <% } %>
            </div>
        </div>

        <% } else { %>
        <div class="row g-4">
        <% for (EmergencyRequest req : emergencyList) {

            String tagClass = "tag-open";
            if ("Fulfilled".equals(req.getStatus())) tagClass = "tag-fulfilled";
            if ("Cancelled".equals(req.getStatus())) tagClass = "tag-cancelled";

            String urgLevel    = req.getUrgencyLevel() != null ? req.getUrgencyLevel() : "";
            String urgClass    = "urgency-low";
            String accentClass = "accent-default";
            String urgIcon     = "bi-circle-fill";
            if      ("Critical".equalsIgnoreCase(urgLevel)) { urgClass="urgency-critical"; accentClass="accent-critical"; urgIcon="bi-exclamation-triangle-fill"; }
            else if ("High"    .equalsIgnoreCase(urgLevel)) { urgClass="urgency-high";     accentClass="accent-high";     urgIcon="bi-exclamation-circle-fill"; }
            else if ("Medium"  .equalsIgnoreCase(urgLevel)) { urgClass="urgency-medium";   accentClass="accent-medium";   urgIcon="bi-dash-circle-fill"; }
            else                                            { urgClass="urgency-low";      accentClass="accent-low";      urgIcon="bi-check-circle-fill"; }
        %>
        <div class="col-lg-6">
            <div class="e-card <%= accentClass %>">

                <div class="d-flex align-items-start gap-3">
                    <div class="e-blood"><%= req.getBloodGroup() %></div>
                    <div class="flex-grow-1">
                        <div class="d-flex align-items-start justify-content-between gap-2 flex-wrap">
                            <div>
                                <div class="e-patient"><%= req.getPatientName() %></div>
                                <div class="e-hospital"><i class="bi bi-hospital me-1"></i><%= req.getHospital() %></div>
                            </div>
                            <div class="d-flex gap-1 flex-wrap">
                                <span class="urgency-badge <%= urgClass %>">
                                    <i class="bi <%= urgIcon %>"></i>
                                    <%= urgLevel.isEmpty() ? "—" : urgLevel %>
                                </span>
                                <span class="status-tag <%= tagClass %>">
                                    <span style="width:5px;height:5px;border-radius:50%;background:currentColor;display:inline-block;"></span>
                                    <%= req.getStatus() %>
                                </span>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="divider-thin"></div>
                <div class="d-flex flex-wrap gap-3">
                    <div class="e-detail">
                        <i class="bi bi-geo-alt-fill"></i>
                        <span><%= req.getCity() %></span>
                    </div>
                    <div class="e-detail">
                        <i class="bi bi-droplet-fill"></i>
                        <span class="units-badge">
                            <%= req.getRequiredUnits() %> unit<%= req.getRequiredUnits() > 1 ? "s":"" %> needed
                        </span>
                    </div>
                </div>

                <% if (loggedUser != null && "Open".equals(req.getStatus())) { %>
                <div class="divider-thin"></div>
                <div class="d-flex gap-2 flex-wrap align-items-center">

                    <%-- Mark Fulfilled: only show if logged-in user is NOT the requester --%>
                    <% if (req.getRequestedBy() == 0 || req.getRequestedBy() != loggedUserId) { %>
                    <form action="emergency" method="post" style="margin:0;"
                          onsubmit="return confirm('Confirm: you donated blood for this request? This will be auto-logged in your Donation History.')">
                        <input type="hidden" name="action" value="updateStatus">
                        <input type="hidden" name="id"     value="<%= req.getRequestId() %>">
                        <input type="hidden" name="status" value="Fulfilled">
                        <button type="submit" class="btn-status btn-fulfill">
                            <i class="bi bi-heart-fill me-1"></i>I Donated — Mark Fulfilled
                        </button>
                    </form>
                    <% } else { %>
                    <span style="font-size:.78rem;color:var(--soft);font-style:italic;">
                        <i class="bi bi-info-circle me-1"></i>Your request — waiting for a donor
                    </span>
                    <% } %>

                    <%-- Cancel: always show to logged-in users --%>
                    <form action="emergency" method="post" style="margin:0;">
                        <input type="hidden" name="action" value="updateStatus">
                        <input type="hidden" name="id"     value="<%= req.getRequestId() %>">
                        <input type="hidden" name="status" value="Cancelled">
                        <button type="submit" class="btn-status btn-cancel">
                            <i class="bi bi-x me-1"></i>Cancel
                        </button>
                    </form>
                </div>
                <% } %>

            </div>
        </div>
        <% } %>
        </div>
        <% } %>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    const toast = document.getElementById('toast');
    if (toast) setTimeout(() => toast.style.opacity = '0', 3500);
</script>
</body>
</html>
