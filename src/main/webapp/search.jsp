<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.util.ArrayList, com.application.model.User" %>
<%
    Object donorObj = request.getAttribute("donors");
    List<User> donors = new ArrayList<User>();
    if (donorObj instanceof List) {
        for (Object o : (List<?>) donorObj) {
            if (o instanceof User) donors.add((User) o);
        }
    }
    String filterBlood = (String) request.getAttribute("filterBlood");
    String filterCity  = (String) request.getAttribute("filterCity");
    String loggedUser  = (session != null) ? (String) session.getAttribute("username") : null;
    boolean searched   = filterBlood != null && !filterBlood.isEmpty()
                      && filterCity  != null && !filterCity.isEmpty();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Find Donor – BloodBridge</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        :root { --crimson:#C0152A;--crimson-deep:#8B0E1D;--crimson-glow:#E8314A;--ivory:#FAF7F2;--charcoal:#1A1A1A;--mid:#4A4A4A;--soft:#9A9A9A;--border:#EDE8E0; }
        * { margin:0;padding:0;box-sizing:border-box; }
        body { font-family:'DM Sans',sans-serif; background:var(--ivory); color:var(--charcoal); }

        .navbar { background:rgba(250,247,242,.95);backdrop-filter:blur(16px);border-bottom:1px solid var(--border);padding:.9rem 0;position:sticky;top:0;z-index:100; }
        .navbar-brand { font-family:'Playfair Display',serif;font-size:1.5rem;font-weight:900;color:var(--charcoal)!important; }
        .brand-dot { width:8px;height:8px;background:var(--crimson);border-radius:50%;display:inline-block;animation:pulse 2s infinite;margin-right:4px; }
        @keyframes pulse { 0%,100%{transform:scale(1)}50%{transform:scale(1.4);opacity:.7} }
        .nav-link { font-size:.875rem;font-weight:500;color:var(--mid)!important;border-radius:6px;padding:.4rem .9rem!important;transition:all .2s; }
        .nav-link:hover { color:var(--crimson)!important;background:rgba(192,21,42,.06); }

        /* SEARCH HEADER */
        .search-header { background:var(--charcoal);padding:3.5rem 0 5rem;position:relative;overflow:hidden; }
        .search-header::before { content:'';position:absolute;right:-80px;top:-80px;width:350px;height:350px;border-radius:50%;background:radial-gradient(circle,rgba(192,21,42,.2) 0%,transparent 70%);pointer-events:none; }
        .sh-tag { font-size:.75rem;font-weight:700;letter-spacing:1.5px;text-transform:uppercase;color:var(--crimson-glow);margin-bottom:.6rem; }
        .sh-title { font-family:'Playfair Display',serif;font-size:2.2rem;font-weight:900;color:#fff;margin-bottom:1.5rem; }

        .search-box { background:rgba(255,255,255,.06);border:1px solid rgba(255,255,255,.1);border-radius:18px;padding:1.5rem; }
        .search-box .form-label { color:rgba(255,255,255,.55);font-size:.78rem;font-weight:600;letter-spacing:.5px;text-transform:uppercase; }
        .search-box .form-select,.search-box .form-control { background:rgba(255,255,255,.07);border:1px solid rgba(255,255,255,.12);color:#fff;border-radius:10px;padding:.75rem 1rem;font-size:.9rem; }
        .search-box .form-select:focus,.search-box .form-control:focus { background:rgba(255,255,255,.1);border-color:var(--crimson-glow);box-shadow:0 0 0 3px rgba(232,49,74,.2);color:#fff;outline:none; }
        .search-box .form-select option { background:#1A1A1A; }
        .btn-do-search { background:var(--crimson);color:#fff;font-weight:700;border:none;border-radius:10px;padding:.75rem 1.8rem;font-size:.9rem;transition:all .2s;display:inline-flex;align-items:center;gap:.5rem;width:100%; justify-content:center; }
        .btn-do-search:hover { background:var(--crimson-glow);transform:translateY(-1px); }

        /* RESULTS */
        .results-section { margin-top:-2rem;position:relative;z-index:10;padding:0 0 4rem; }
        .results-meta { display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:.5rem;margin-bottom:1.5rem;padding:.9rem 1.2rem;background:#fff;border:1px solid var(--border);border-radius:12px;font-size:.875rem; }

        /* DONOR CARD */
        .donor-card { background:#fff;border:1px solid var(--border);border-radius:18px;padding:1.5rem;transition:all .3s;animation:slideIn .4s ease both; }
        @keyframes slideIn { from{opacity:0;transform:translateY(16px)} to{opacity:1;transform:translateY(0)} }
        .donor-card:nth-child(2){animation-delay:.08s}
        .donor-card:nth-child(3){animation-delay:.14s}
        .donor-card:nth-child(n+4){animation-delay:.2s}
        .donor-card:hover { transform:translateY(-4px);box-shadow:0 16px 50px rgba(0,0,0,.09); }
        .donor-avatar { width:52px;height:52px;border-radius:14px;background:linear-gradient(135deg,var(--crimson),var(--crimson-glow));display:flex;align-items:center;justify-content:center;font-family:'Playfair Display',serif;font-size:1.2rem;font-weight:900;color:#fff;flex-shrink:0; }
        .donor-name   { font-weight:700;font-size:1rem;margin-bottom:.15rem; }
        .donor-meta   { font-size:.82rem;color:var(--soft); }
        .blood-tag    { background:rgba(192,21,42,.08);color:var(--crimson);font-weight:800;font-size:.85rem;padding:.25rem .65rem;border-radius:8px; }
        .avail-tag    { background:rgba(34,197,94,.1);color:#16a34a;font-size:.75rem;font-weight:700;padding:.25rem .7rem;border-radius:20px;display:inline-flex;align-items:center;gap:.35rem; }
        .call-btn     { background:var(--ivory);color:var(--charcoal);font-weight:600;font-size:.85rem;border:1.5px solid var(--border);border-radius:10px;padding:.5rem 1.1rem;text-decoration:none;transition:all .2s;display:inline-flex;align-items:center;gap:.4rem; }
        .call-btn:hover { background:var(--crimson);color:#fff;border-color:var(--crimson); }

        /* EMPTY */
        .empty-state { text-align:center;padding:4rem 2rem;background:#fff;border-radius:20px;border:1px solid var(--border); }
        .empty-icon  { font-size:3.5rem;color:var(--border);margin-bottom:1rem; }
        .empty-title { font-family:'Playfair Display',serif;font-size:1.5rem;font-weight:700;margin-bottom:.5rem; }
        .empty-sub   { color:var(--soft);font-size:.9rem; }
    </style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="index.jsp"><span class="brand-dot"></span>BloodBridge</a>
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#nav"><span class="navbar-toggler-icon"></span></button>
        <div class="collapse navbar-collapse" id="nav">
            <ul class="navbar-nav mx-auto gap-1">
                <li class="nav-item"><a class="nav-link" href="index.jsp"><i class="bi bi-house me-1"></i>Home</a></li>
                <li class="nav-item"><a class="nav-link active" href="search"><i class="bi bi-search me-1"></i>Find Donor</a></li>
                <li class="nav-item"><a class="nav-link" href="emergency"><i class="bi bi-heartbeat me-1"></i>Emergency</a></li>
                <li class="nav-item"><a class="nav-link" href="register.jsp"><i class="bi bi-heart me-1"></i>Become Donor</a></li>
            </ul>
            <div class="d-flex gap-2">
                <% if (loggedUser != null) { %>
                <a href="dashboard.jsp" class="nav-link" style="background:var(--crimson);color:#fff!important;border-radius:8px;font-weight:600;">Dashboard</a>
                <% } else { %>
                <a href="login.jsp"    class="nav-link" style="border:1.5px solid var(--border);border-radius:8px;">Sign In</a>
                <a href="register.jsp" class="nav-link" style="background:var(--crimson);color:#fff!important;border-radius:8px;font-weight:600;">Register</a>
                <% } %>
            </div>
        </div>
    </div>
</nav>

<!-- SEARCH HEADER -->
<div class="search-header">
    <div class="container">
        <div class="sh-tag"><i class="bi bi-search me-1"></i>Donor Search</div>
        <h1 class="sh-title">Find Available Donors</h1>
        <div class="search-box">
            <form action="search" method="get">
                <div class="row g-3 align-items-end">
                    <div class="col-md-4">
                        <label class="form-label">Blood Group</label>
                        <select class="form-select" name="blood" required>
                            <option value="" disabled <%= (filterBlood==null||filterBlood.isEmpty())?"selected":"" %>>Select Group</option>
                            <% for (String g : new String[]{"A+","A-","B+","B-","AB+","AB-","O+","O-"}) { %>
                            <option value="<%= g %>" <%= g.equals(filterBlood)?"selected":"" %>><%= g %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="col-md-5">
                        <label class="form-label">City</label>
                        <input type="text" class="form-control" name="city"
                               value="<%= filterCity!=null?filterCity:"" %>"
                               placeholder="Enter city name..." required>
                    </div>
                    <div class="col-md-3">
                        <button type="submit" class="btn-do-search">
                            <i class="bi bi-search"></i> Search
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- RESULTS -->
<div class="results-section">
    <div class="container">

        <% if (searched) { %>
        <div class="results-meta">
            <span style="font-weight:700;">
                <i class="bi bi-droplet-fill me-1" style="color:var(--crimson);"></i>
                <strong><%= donors.size() %></strong> donor<%= donors.size()!=1?"s":"" %> found
                for <strong><%= filterBlood %></strong> in <strong><%= filterCity %></strong>
            </span>
            <a href="search.jsp" style="color:var(--soft);text-decoration:none;font-size:.82rem;">
                <i class="bi bi-x me-1"></i>Clear
            </a>
        </div>
        <% } %>

        <%-- No search yet --%>
        <% if (!searched) { %>
        <div class="empty-state mt-3">
            <div class="empty-icon"><i class="bi bi-search"></i></div>
            <div class="empty-title">Search for a Donor</div>
            <div class="empty-sub">Select a blood group and enter a city above to find available donors.</div>
        </div>

        <%-- Searched but no results --%>
        <% } else if (donors.isEmpty()) { %>
        <div class="empty-state">
            <div class="empty-icon"><i class="bi bi-emoji-frown"></i></div>
            <div class="empty-title">No Donors Found</div>
            <div class="empty-sub">
                No available donors for <strong><%= filterBlood %></strong> in <strong><%= filterCity %></strong>.
                Try a nearby city or post an <a href="emergency" style="color:var(--crimson);">emergency request</a>.
            </div>
        </div>

        <%-- Results --%>
        <% } else { %>
        <div class="row g-4">
            <% for (User donor : donors) { %>
            <div class="col-lg-6">
                <div class="donor-card">
                    <div class="d-flex align-items-center gap-3">
                        <div class="donor-avatar"><%= donor.getName().substring(0,1).toUpperCase() %></div>
                        <div class="flex-grow-1">
                            <div class="d-flex align-items-center justify-content-between flex-wrap gap-2">
                                <div>
                                    <div class="donor-name"><%= donor.getName() %></div>
                                    <div class="donor-meta">
                                        <i class="bi bi-geo-alt me-1"></i><%= donor.getCity() %>
                                    </div>
                                </div>
                                <div class="d-flex gap-2 flex-wrap align-items-center">
                                    <span class="blood-tag"><%= donor.getBloodGroup() %></span>
                                    <span class="avail-tag">
                                        <span style="width:6px;height:6px;border-radius:50%;background:#16a34a;display:inline-block;"></span>
                                        Available
                                    </span>
                                </div>
                            </div>
                            <div class="mt-2">
                                <a href="tel:<%= donor.getMobile() %>" class="call-btn">
                                    <i class="bi bi-telephone-fill"></i> <%= donor.getMobile() %>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <% } %>
        </div>
        <% } %>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
