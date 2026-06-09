<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.util.ArrayList, com.application.model.DonationHistory, java.sql.Date, java.text.SimpleDateFormat, java.util.Calendar" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String username = (String) session.getAttribute("username");

    // Safe unchecked cast — suppress warning
    Object listObj = request.getAttribute("donationList");
    List<DonationHistory> donationList = new ArrayList<DonationHistory>();
    if (listObj instanceof List) {
        for (Object o : (List<?>) listObj) {
            if (o instanceof DonationHistory) donationList.add((DonationHistory) o);
        }
    }

    // Safe Integer unboxing
    Object totalObj   = request.getAttribute("totalDonations");
    Object donorIdObj = request.getAttribute("donorId");
    int total   = (totalObj   instanceof Integer) ? ((Integer) totalObj).intValue()   : 0;
    int donorId = (donorIdObj instanceof Integer) ? ((Integer) donorIdObj).intValue() : -1;

    Date lastDate = (request.getAttribute("lastDonationDate") instanceof Date)
                  ? (Date) request.getAttribute("lastDonationDate") : null;

    SimpleDateFormat displayFmt = new SimpleDateFormat("dd MMM yyyy");
    SimpleDateFormat inputFmt   = new SimpleDateFormat("yyyy-MM-dd");

    // Calculate next eligible date (90 days after last donation)
    String  nextEligible = "Now";
    boolean canDonate    = true;
    if (lastDate != null) {
        Calendar cal = Calendar.getInstance();
        cal.setTime(lastDate);
        cal.add(Calendar.DAY_OF_YEAR, 90);
        Date nextDate = new Date(cal.getTimeInMillis());
        Date today    = new Date(System.currentTimeMillis());
        if (nextDate.after(today)) {
            nextEligible = displayFmt.format(nextDate);
            canDonate    = false;
        }
    }

    // Today's date string for max="" on date input
    String todayStr = inputFmt.format(new java.util.Date());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Donation History – BloodBridge</title>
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
        .navbar { background:rgba(250,247,242,.96); backdrop-filter:blur(16px); border-bottom:1px solid var(--border); padding:.9rem 0; position:sticky; top:0; z-index:100; }
        .navbar-brand { font-family:'Playfair Display',serif; font-size:1.5rem; font-weight:900; color:var(--charcoal)!important; }
        .brand-dot { width:8px;height:8px;background:var(--crimson);border-radius:50%;display:inline-block;animation:pulse 2s infinite;margin-right:4px; }
        @keyframes pulse { 0%,100%{transform:scale(1)} 50%{transform:scale(1.4);opacity:.7} }
        .nav-link { font-size:.875rem;font-weight:500;color:var(--mid)!important;border-radius:6px;padding:.4rem .9rem!important;transition:all .2s; }
        .nav-link:hover { color:var(--crimson)!important;background:rgba(192,21,42,.06); }

        /* HERO */
        .page-hero {
            background:linear-gradient(135deg,var(--charcoal) 0%,#1a0a0a 100%);
            padding:3rem 0 6rem; position:relative; overflow:hidden;
        }
        .page-hero::before {
            content:''; position:absolute; right:-80px; top:-80px;
            width:420px; height:420px; border-radius:50%;
            background:radial-gradient(circle,rgba(192,21,42,.22) 0%,transparent 70%);
            animation:orbDrift 7s ease-in-out infinite; pointer-events:none;
        }
        .page-hero::after {
            content:''; position:absolute; left:-60px; bottom:-60px;
            width:260px; height:260px; border-radius:50%;
            background:radial-gradient(circle,rgba(192,21,42,.1) 0%,transparent 70%);
            animation:orbDrift 9s ease-in-out 2s infinite reverse; pointer-events:none;
        }
        @keyframes orbDrift { 0%,100%{transform:translate(0,0) scale(1)} 50%{transform:translate(-30px,20px) scale(1.08)} }

        /* floating drop particles */
        #heroCanvas { position:absolute;inset:0;width:100%;height:100%;pointer-events:none;opacity:.4; }

        .hero-badge { display:inline-flex;align-items:center;gap:.5rem;background:rgba(192,21,42,.15);border:1px solid rgba(192,21,42,.3);color:var(--crimson-glow);font-size:.75rem;font-weight:600;letter-spacing:1px;text-transform:uppercase;padding:.35rem .9rem;border-radius:20px;margin-bottom:1rem;animation:popIn .5s cubic-bezier(.34,1.56,.64,1) .1s both; }
        .hero-title { font-family:'Playfair Display',serif;font-size:clamp(1.8rem,4vw,2.5rem);font-weight:900;color:#fff;margin-bottom:.4rem;animation:slideUp .5s ease .2s both; }
        .hero-sub   { color:rgba(255,255,255,.45);font-size:.9rem;animation:slideUp .5s ease .3s both; }
        @keyframes popIn   { from{opacity:0;transform:scale(.7)} to{opacity:1;transform:scale(1)} }
        @keyframes slideUp { from{opacity:0;transform:translateY(18px)} to{opacity:1;transform:translateY(0)} }

        /* STAT CARDS row inside hero */
        .stat-row { display:flex; gap:1rem; flex-wrap:wrap; margin-top:2rem; animation:slideUp .5s ease .4s both; }
        .stat-card {
            background:rgba(255,255,255,.07); border:1px solid rgba(255,255,255,.1);
            border-radius:16px; padding:1rem 1.4rem; min-width:140px;
            transition:background .2s, transform .2s;
        }
        .stat-card:hover { background:rgba(255,255,255,.12); transform:translateY(-3px); }
        .stat-num   { font-family:'Playfair Display',serif; font-size:2rem; font-weight:900; color:#fff; line-height:1; }
        .stat-label { font-size:.75rem; color:rgba(255,255,255,.5); margin-top:.25rem; font-weight:500; letter-spacing:.3px; }
        .stat-icon  { font-size:1.1rem; margin-bottom:.4rem; }

        /* ADD DONATION FORM CARD — floats out of hero */
        .add-card-wrap { margin-top:-3.5rem; position:relative; z-index:20; padding-bottom:2rem; }
        .add-card {
            background:#fff; border:1px solid var(--border); border-radius:22px;
            padding:1.8rem 2rem; box-shadow:0 20px 60px rgba(0,0,0,.1);
            animation:cardRise .6s cubic-bezier(.34,1.56,.64,1) .5s both;
        }
        @keyframes cardRise { from{opacity:0;transform:translateY(30px) scale(.97)} to{opacity:1;transform:translateY(0) scale(1)} }

        .add-card-title { font-family:'Playfair Display',serif;font-size:1.1rem;font-weight:700;margin-bottom:1.2rem;display:flex;align-items:center;gap:.6rem; }
        .add-card-title i { color:var(--crimson); }

        .form-label { font-size:.75rem;font-weight:700;letter-spacing:.5px;text-transform:uppercase;color:var(--mid);margin-bottom:.4rem; }
        .form-control, .form-select { border:1.5px solid var(--border);border-radius:10px;padding:.7rem 1rem;font-size:.88rem;transition:border-color .2s,box-shadow .2s; }
        .form-control:focus, .form-select:focus { border-color:var(--crimson);box-shadow:0 0 0 3px rgba(192,21,42,.1);outline:none; }

        .btn-add {
            background:var(--crimson);color:#fff;font-weight:700;font-size:.9rem;
            border:none;border-radius:10px;padding:.72rem 1.8rem;
            display:inline-flex;align-items:center;gap:.5rem;
            transition:all .2s; cursor:pointer;
            box-shadow:0 4px 16px rgba(192,21,42,.25);
        }
        .btn-add:hover { background:var(--crimson-deep);transform:translateY(-1px);box-shadow:0 8px 24px rgba(192,21,42,.35); }
        .btn-add:disabled { background:#ccc;box-shadow:none;cursor:not-allowed;transform:none; }

        .ineligible-note {
            background:rgba(234,88,12,.08);border:1px solid rgba(234,88,12,.2);
            border-radius:10px;padding:.75rem 1rem;font-size:.82rem;color:#c2410c;
            display:flex;align-items:center;gap:.5rem;
        }

        /* HISTORY TABLE SECTION */
        .history-section { padding:0 0 4rem; }
        .section-header { display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:1rem;margin-bottom:1.2rem; }
        .section-title  { font-family:'Playfair Display',serif;font-size:1.4rem;font-weight:900;color:var(--charcoal); }

        /* TIMELINE LAYOUT */
        .timeline { position:relative; padding-left:2rem; }
        .timeline::before {
            content:''; position:absolute; left:.45rem; top:0; bottom:0;
            width:2px; background:linear-gradient(to bottom, var(--crimson), transparent);
            border-radius:2px;
        }

        .timeline-item {
            position:relative; margin-bottom:1.2rem;
            animation:fadeItem .4s ease both;
        }
        .timeline-item:nth-child(1){animation-delay:.05s}
        .timeline-item:nth-child(2){animation-delay:.1s}
        .timeline-item:nth-child(3){animation-delay:.15s}
        .timeline-item:nth-child(4){animation-delay:.2s}
        .timeline-item:nth-child(n+5){animation-delay:.25s}
        @keyframes fadeItem { from{opacity:0;transform:translateX(-14px)} to{opacity:1;transform:translateX(0)} }

        /* dot on timeline */
        .timeline-dot {
            position:absolute; left:-1.55rem; top:.9rem;
            width:12px; height:12px; border-radius:50%;
            background:var(--crimson); border:2px solid #fff;
            box-shadow:0 0 0 3px rgba(192,21,42,.2);
        }

        .timeline-card {
            background:#fff; border:1px solid var(--border); border-radius:16px;
            padding:1.2rem 1.4rem; transition:all .25s;
            display:flex; align-items:center; justify-content:space-between;
            gap:1rem; flex-wrap:wrap;
        }
        .timeline-card:hover { box-shadow:0 8px 30px rgba(0,0,0,.08); transform:translateX(4px); }

        .donation-num {
            width:36px;height:36px;border-radius:10px;
            background:rgba(192,21,42,.08);color:var(--crimson);
            display:flex;align-items:center;justify-content:center;
            font-family:'Playfair Display',serif;font-weight:900;font-size:.95rem;
            flex-shrink:0;
        }
        .donation-hospital { font-weight:600;font-size:.92rem; }
        .donation-date     { font-size:.8rem;color:var(--soft);margin-top:.15rem;display:flex;align-items:center;gap:.3rem; }

        .days-ago { font-size:.72rem;font-weight:600;padding:.2rem .6rem;border-radius:20px;background:rgba(192,21,42,.07);color:var(--crimson); }

        .btn-delete {
            background:transparent;border:1.5px solid var(--border);color:var(--soft);
            border-radius:8px;padding:.35rem .75rem;font-size:.78rem;
            cursor:pointer;transition:all .2s;display:inline-flex;align-items:center;gap:.3rem;
        }
        .btn-delete:hover { background:#fef2f2;border-color:#fecaca;color:#dc2626; }

        /* EMPTY STATE */
        .empty-state { text-align:center;padding:3.5rem 2rem;background:#fff;border-radius:18px;border:1px solid var(--border); }
        .empty-icon  { font-size:3rem;color:var(--border);margin-bottom:.8rem; }
        .empty-title { font-family:'Playfair Display',serif;font-size:1.3rem;font-weight:700;margin-bottom:.4rem; }
        .empty-sub   { color:var(--soft);font-size:.875rem; }

        /* TOAST */
        .top-toast { position:fixed;top:80px;right:1.5rem;z-index:9999; }
        .toast-msg { padding:.85rem 1.4rem;border-radius:12px;font-size:.875rem;font-weight:600;box-shadow:0 8px 30px rgba(0,0,0,.12);display:flex;align-items:center;gap:.6rem;animation:toastIn .4s ease;transition:opacity .5s; }
        @keyframes toastIn { from{opacity:0;transform:translateX(30px)} to{opacity:1;transform:translateX(0)} }
        .toast-success { background:#fff;border:1px solid #bbf7d0;color:#16a34a; }
        .toast-error   { background:#fff;border:1px solid #fecaca;color:#dc2626; }
    </style>
</head>
<body>

<!-- TOAST -->
<% if ("1".equals(request.getParameter("success"))) { %>
<div class="top-toast" id="toast">
    <div class="toast-msg toast-success"><i class="bi bi-check-circle-fill"></i> Donation record added successfully!</div>
</div>
<% } else if ("1".equals(request.getParameter("error"))) { %>
<div class="top-toast" id="toast">
    <div class="toast-msg toast-error"><i class="bi bi-exclamation-circle-fill"></i> Failed to add record. Try again.</div>
</div>
<% } %>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="index.jsp"><span class="brand-dot"></span>BloodBridge</a>
        <div class="d-flex gap-2 align-items-center ms-auto">
            <a href="dashboard.jsp" class="nav-link"><i class="bi bi-arrow-left me-1"></i>Dashboard</a>
            <a href="logout.jsp" class="nav-link" style="border:1.5px solid var(--border);border-radius:8px;">Logout</a>
        </div>
    </div>
</nav>

<!-- HERO -->
<div class="page-hero">
    <canvas id="heroCanvas"></canvas>
    <div class="container" style="position:relative;z-index:5;">
        <div class="hero-badge"><i class="bi bi-droplet-fill"></i> Donation History</div>
        <h1 class="hero-title">Your Donation Journey</h1>
        <p class="hero-sub">Every donation you've made — tracked, celebrated, remembered.</p>

        <!-- Stat row -->
        <div class="stat-row">
            <div class="stat-card">
                <div class="stat-icon" style="color:#fca5a5;">🩸</div>
                <div class="stat-num"><%= total %></div>
                <div class="stat-label">Total Donations</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon" style="color:#fca5a5;">❤️</div>
                <div class="stat-num"><%= total * 3 %></div>
                <div class="stat-label">Lives Impacted</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon" style="color:#fca5a5;">📅</div>
                <div class="stat-num" style="font-size:1.1rem;padding-top:.3rem;">
                    <%= lastDate != null ? displayFmt.format(lastDate) : "—" %>
                </div>
                <div class="stat-label">Last Donated</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon" style="color:<%= canDonate ? "#86efac" : "#fca5a5" %>;">
                    <%= canDonate ? "✅" : "⏳" %>
                </div>
                <div class="stat-num" style="font-size:1rem;padding-top:.3rem;color:<%= canDonate ? "#86efac" : "#fca5a5" %>;">
                    <%= canDonate ? "Eligible" : nextEligible %>
                </div>
                <div class="stat-label">Next Eligible</div>
            </div>
        </div>
    </div>
</div>

<!-- ADD DONATION FORM -->
<div class="add-card-wrap">
    <div class="container">
        <div class="add-card">
            <div class="add-card-title">
                <i class="bi bi-plus-circle-fill"></i> Log a New Donation
            </div>

            <% if (!canDonate) { %>
            <div class="ineligible-note mb-3">
                <i class="bi bi-clock-fill"></i>
                You can donate again after <strong><%= nextEligible %></strong> (90 days after your last donation).
                You can still log past donations below.
            </div>
            <% } %>

            <form action="donation-history" method="post">
                <input type="hidden" name="action" value="add">
                <div class="row g-3 align-items-end">
                    <div class="col-md-5">
                        <label class="form-label">Hospital Name</label>
                        <input type="text" class="form-control" name="hospital"
                               placeholder="e.g. Apollo Hospital, Hyderabad" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Donation Date</label>
                        <input type="date" class="form-control" name="donationDate"
                               max="<%= todayStr %>" required>
                    </div>
                    <div class="col-md-3">
                        <button type="submit" class="btn-add w-100">
                            <i class="bi bi-plus-lg"></i> Add Record
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- HISTORY LIST -->
<div class="history-section">
    <div class="container">
        <div class="section-header">
            <div class="section-title">
                <i class="bi bi-clock-history me-2" style="color:var(--crimson);"></i>
                Donation Records
            </div>
            <% if (total > 0) { %>
            <span style="font-size:.85rem;color:var(--soft);">
                <i class="bi bi-sort-down me-1"></i> Latest first
            </span>
            <% } %>
        </div>

        <% if (donationList == null || donationList.isEmpty()) { %>
        <div class="empty-state">
            <div class="empty-icon"><i class="bi bi-droplet"></i></div>
            <div class="empty-title">No Donations Recorded Yet</div>
            <div class="empty-sub">Use the form above to log your first donation.</div>
        </div>
        <% } else { %>
        <div class="timeline">
            <% int idx = donationList.size();
               for (DonationHistory d : donationList) {
                   // Calculate days ago
                   long diffMs   = System.currentTimeMillis() - d.getDonationDate().getTime();
                   long diffDays = diffMs / (1000L * 60 * 60 * 24);
                   String daysAgoStr;
                   if      (diffDays == 0) daysAgoStr = "Today";
                   else if (diffDays == 1) daysAgoStr = "Yesterday";
                   else if (diffDays < 30) daysAgoStr = diffDays + "d ago";
                   else if (diffDays < 365) daysAgoStr = (diffDays / 30) + "mo ago";
                   else                   daysAgoStr = (diffDays / 365) + "yr ago";
            %>
            <div class="timeline-item">
                <div class="timeline-dot"></div>
                <div class="timeline-card">
                    <div class="d-flex align-items-center gap-3">
                        <div class="donation-num">#<%= idx-- %></div>
                        <div>
                            <div class="donation-hospital">
                                <i class="bi bi-hospital-fill me-1" style="color:var(--crimson);font-size:.85rem;"></i>
                                <%= d.getHospital() %>
                            </div>
                            <div class="donation-date">
                                <i class="bi bi-calendar3"></i>
                                <%= displayFmt.format(d.getDonationDate()) %>
                                <span class="days-ago"><%= daysAgoStr %></span>
                            </div>
                        </div>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <span style="font-size:.75rem;background:rgba(34,197,94,.1);color:#16a34a;font-weight:600;padding:.22rem .65rem;border-radius:20px;">
                            <i class="bi bi-check2 me-1"></i>Donated
                        </span>
                        <form action="donation-history" method="post" style="margin:0;"
                              onsubmit="return confirm('Remove this donation record?')">
                            <input type="hidden" name="action"     value="delete">
                            <input type="hidden" name="donationId" value="<%= d.getDonationId() %>">
                            <button type="submit" class="btn-delete">
                                <i class="bi bi-trash3"></i> Remove
                            </button>
                        </form>
                    </div>
                </div>
            </div>
            <% } %>
        </div>
        <% } %>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    /* Toast dismiss */
    const toast = document.getElementById('toast');
    if (toast) setTimeout(() => toast.style.opacity = '0', 3500);

    /* Blood drop particles on hero canvas */
    (function() {
        const canvas = document.getElementById('heroCanvas');
        if (!canvas) return;
        const ctx  = canvas.getContext('2d');
        const hero = canvas.parentElement;

        function resize() { canvas.width = hero.offsetWidth; canvas.height = hero.offsetHeight; }
        resize();
        window.addEventListener('resize', resize);

        const TOTAL = 18;
        const particles = Array.from({ length: TOTAL }, () => spawn(true));

        function spawn(randomY) {
            const size = 4 + Math.random() * 9;
            return {
                x: Math.random() * canvas.width,
                y: randomY ? Math.random() * canvas.height : canvas.height + size,
                size,
                speedX: (Math.random() - .5) * .5,
                speedY: -(0.3 + Math.random() * 0.65),
                opacity: .1 + Math.random() * .2,
                wobble: Math.random() * Math.PI * 2,
                wobbleSpeed: .01 + Math.random() * .02,
            };
        }

        function drawDrop(x, y, r, a) {
            ctx.save();
            ctx.globalAlpha = a;
            ctx.fillStyle   = '#E8314A';
            ctx.beginPath();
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
                p.x += p.speedX + Math.sin(p.wobble) * .4;
                p.y += p.speedY;
                drawDrop(p.x, p.y, p.size / 2, p.opacity);
                if (p.y < -p.size * 3) particles[i] = spawn(false);
            });
            requestAnimationFrame(animate);
        }
        animate();
    })();
</script>
</body>
</html>
