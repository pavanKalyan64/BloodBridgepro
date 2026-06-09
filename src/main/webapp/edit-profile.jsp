<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String username   = (String) session.getAttribute("username");
    String email      = (String) session.getAttribute("email");
    String bloodGroup = (String) session.getAttribute("bloodGroup");
    String city       = (String) session.getAttribute("city");
    String mobile     = (String) session.getAttribute("mobile");

    if (username   == null) username   = "";
    if (email      == null) email      = "";
    if (bloodGroup == null) bloodGroup = "";
    if (city       == null) city       = "";
    if (mobile     == null) mobile     = "";

    String successMsg = (String) session.getAttribute("profileUpdateSuccess");
    String errorMsg   = (String) session.getAttribute("profileUpdateError");
    session.removeAttribute("profileUpdateSuccess");
    session.removeAttribute("profileUpdateError");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Profile – BloodBridge</title>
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
        body { font-family:'DM Sans',sans-serif; background:var(--ivory); color:var(--charcoal); min-height:100vh; }

        /* NAVBAR */
        .navbar { background:rgba(250,247,242,.96); backdrop-filter:blur(16px); border-bottom:1px solid var(--border); padding:.9rem 0; position:sticky; top:0; z-index:100; }
        .navbar-brand { font-family:'Playfair Display',serif; font-size:1.5rem; font-weight:900; color:var(--charcoal)!important; }
        .brand-dot { width:8px;height:8px;background:var(--crimson);border-radius:50%;display:inline-block;animation:pulse 2s infinite;margin-right:4px; }
        @keyframes pulse { 0%,100%{transform:scale(1)} 50%{transform:scale(1.4);opacity:.7} }
        .nav-link { font-size:.875rem;font-weight:500;color:var(--mid)!important;border-radius:6px;padding:.4rem .9rem!important;transition:all .2s; }
        .nav-link:hover { color:var(--crimson)!important;background:rgba(192,21,42,.06); }

        /* HERO */
        .page-hero {
            background:linear-gradient(135deg,var(--charcoal) 0%,#2A1A1A 100%);
            padding:2.8rem 0 5rem; position:relative; overflow:hidden;
        }
        .page-hero::before { content:'';position:absolute;right:-80px;top:-80px;width:380px;height:380px;border-radius:50%;background:radial-gradient(circle,rgba(192,21,42,.2) 0%,transparent 70%);pointer-events:none;animation:orbDrift 8s ease-in-out infinite; }
        @keyframes orbDrift { 0%,100%{transform:translate(0,0)} 50%{transform:translate(-40px,30px)} }

        .hero-badge { display:inline-flex;align-items:center;gap:.5rem;background:rgba(192,21,42,.15);border:1px solid rgba(192,21,42,.3);color:var(--crimson-glow);font-size:.75rem;font-weight:600;letter-spacing:1px;text-transform:uppercase;padding:.35rem .9rem;border-radius:20px;margin-bottom:1rem;animation:badgePop .5s cubic-bezier(.34,1.56,.64,1) .1s both; }
        .hero-title { font-family:'Playfair Display',serif;font-size:2rem;font-weight:900;color:#fff;margin-bottom:.3rem;animation:slideUp .5s ease .2s both; }
        .hero-sub   { color:rgba(255,255,255,.45);font-size:.9rem;animation:slideUp .5s ease .3s both; }
        @keyframes badgePop { from{opacity:0;transform:scale(.7)} to{opacity:1;transform:scale(1)} }
        @keyframes slideUp  { from{opacity:0;transform:translateY(18px)} to{opacity:1;transform:translateY(0)} }

        /* AVATAR CIRCLE */
        .avatar-wrap { animation:slideUp .5s ease .35s both; }
        .avatar-circle {
            width:80px;height:80px;border-radius:50%;
            background:linear-gradient(135deg,var(--crimson),var(--crimson-glow));
            display:flex;align-items:center;justify-content:center;
            font-family:'Playfair Display',serif;font-size:2rem;font-weight:900;color:#fff;
            border:3px solid rgba(255,255,255,.2);
            flex-shrink:0;
        }

        /* FORM CARD */
        .form-wrap { margin-top:-3rem; position:relative; z-index:20; padding-bottom:4rem; }
        .form-card {
            background:#fff; border:1px solid var(--border); border-radius:24px;
            box-shadow:0 20px 60px rgba(0,0,0,.10);
            overflow:hidden;
            animation:cardRise .6s cubic-bezier(.34,1.56,.64,1) .4s both;
        }
        @keyframes cardRise { from{opacity:0;transform:translateY(40px) scale(.97)} to{opacity:1;transform:translateY(0) scale(1)} }

        /* SECTION TABS inside card */
        .card-tab-header {
            display:flex; border-bottom:1px solid var(--border);
            background:var(--ivory);
        }
        .card-tab {
            padding:1rem 1.6rem; font-size:.82rem; font-weight:700;
            letter-spacing:.4px; text-transform:uppercase; color:var(--soft);
            border-bottom:2px solid transparent; cursor:pointer;
            transition:all .2s; user-select:none;
        }
        .card-tab.active { color:var(--crimson); border-bottom-color:var(--crimson); background:#fff; }

        .tab-pane { display:none; padding:2rem 2.2rem; }
        .tab-pane.active { display:block; animation:fadePane .35s ease; }
        @keyframes fadePane { from{opacity:0;transform:translateY(10px)} to{opacity:1;transform:translateY(0)} }

        /* FORM FIELDS */
        .field-group { margin-bottom:1.4rem; }
        .field-label {
            font-size:.75rem; font-weight:700; letter-spacing:.5px;
            text-transform:uppercase; color:var(--mid); margin-bottom:.45rem;
            display:flex; align-items:center; gap:.4rem;
        }
        .field-label i { color:var(--crimson); font-size:.85rem; }
        .field-input, .field-select {
            width:100%; border:1.5px solid var(--border); border-radius:12px;
            padding:.78rem 1rem; font-size:.92rem; font-family:'DM Sans',sans-serif;
            transition:border-color .2s, box-shadow .2s, transform .15s;
            background:#fff; color:var(--charcoal);
            outline:none;
        }
        .field-input:focus, .field-select:focus {
            border-color:var(--crimson);
            box-shadow:0 0 0 3px rgba(192,21,42,.1);
            transform:translateY(-1px);
        }
        .field-input:hover, .field-select:hover { border-color:var(--soft); }

        /* input icon wrapper */
        .input-icon-wrap { position:relative; }
        .input-icon-wrap i {
            position:absolute; left:1rem; top:50%; transform:translateY(-50%);
            color:var(--soft); font-size:.95rem; pointer-events:none;
            transition:color .2s;
        }
        .input-icon-wrap .field-input { padding-left:2.6rem; }
        .input-icon-wrap:focus-within i { color:var(--crimson); }

        /* PASSWORD STRENGTH */
        .pwd-strength { height:4px; border-radius:2px; margin-top:.5rem; transition:width .4s, background .4s; width:0; }
        .pwd-hint { font-size:.75rem; color:var(--soft); margin-top:.3rem; }

        /* SUBMIT BUTTON */
        .btn-update {
            background:var(--crimson); color:#fff; font-weight:700; font-size:.95rem;
            border:none; border-radius:12px; padding:.85rem 2.2rem;
            display:inline-flex; align-items:center; gap:.5rem;
            transition:all .25s; cursor:pointer;
            box-shadow:0 6px 20px rgba(192,21,42,.28);
            position:relative; overflow:hidden;
        }
        .btn-update::after {
            content:''; position:absolute; inset:0;
            background:rgba(255,255,255,.15);
            transform:translateX(-100%) skewX(-15deg);
            transition:transform .4s;
        }
        .btn-update:hover::after { transform:translateX(110%) skewX(-15deg); }
        .btn-update:hover { background:var(--crimson-deep); transform:translateY(-2px); box-shadow:0 10px 28px rgba(192,21,42,.38); }
        .btn-update:active { transform:scale(.97); }

        .btn-cancel {
            background:transparent; color:var(--mid); font-weight:600; font-size:.9rem;
            border:1.5px solid var(--border); border-radius:12px; padding:.82rem 1.6rem;
            text-decoration:none; display:inline-flex; align-items:center; gap:.4rem;
            transition:all .2s;
        }
        .btn-cancel:hover { border-color:var(--crimson); color:var(--crimson); background:rgba(192,21,42,.04); }

        /* TOAST */
        .top-toast { position:fixed;top:82px;right:1.5rem;z-index:9999; }
        .toast-msg { padding:.85rem 1.4rem;border-radius:12px;font-size:.875rem;font-weight:600;box-shadow:0 8px 30px rgba(0,0,0,.12);display:flex;align-items:center;gap:.6rem;animation:slideToast .4s ease;transition:opacity .5s; }
        @keyframes slideToast { from{opacity:0;transform:translateX(30px)} to{opacity:1;transform:translateX(0)} }
        .toast-success { background:#fff;border:1px solid #bbf7d0;color:#16a34a; }
        .toast-error   { background:#fff;border:1px solid #fecaca;color:#dc2626; }

        /* CHANGE INDICATOR */
        .changed { border-color:var(--crimson) !important; box-shadow:0 0 0 3px rgba(192,21,42,.08); }
        .field-changed-badge { font-size:.7rem;color:var(--crimson);font-weight:600;margin-left:.4rem;animation:badgePop .3s ease; }
    </style>
</head>
<body>

<!-- TOAST -->
<% if (successMsg != null) { %>
<div class="top-toast" id="toast">
    <div class="toast-msg toast-success"><i class="bi bi-check-circle-fill"></i> <%= successMsg %></div>
</div>
<% } else if (errorMsg != null) { %>
<div class="top-toast" id="toast">
    <div class="toast-msg toast-error"><i class="bi bi-exclamation-circle-fill"></i> <%= errorMsg %></div>
</div>
<% } %>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="index.jsp"><span class="brand-dot"></span>BloodBridge</a>
        <div class="d-flex gap-2 align-items-center ms-auto">
            <a href="dashboard.jsp" class="nav-link"><i class="bi bi-arrow-left me-1"></i>Back to Dashboard</a>
        </div>
    </div>
</nav>

<!-- HERO -->
<div class="page-hero">
    <div class="container">
        <div class="d-flex align-items-center gap-4">
            <div class="avatar-wrap">
                <div class="avatar-circle"><%= username.substring(0,1).toUpperCase() %></div>
            </div>
            <div>
                <div class="hero-badge"><i class="bi bi-pencil-fill"></i> Edit Profile</div>
                <h1 class="hero-title"><%= username %></h1>
                <p class="hero-sub">Update your personal details and keep your donor profile accurate.</p>
            </div>
        </div>
    </div>
</div>

<!-- FORM CARD -->
<div class="form-wrap">
    <div class="container">
        <div class="form-card">

            <!-- Tabs -->
            <div class="card-tab-header">
                <div class="card-tab active" onclick="switchTab('personal', this)">
                    <i class="bi bi-person me-1"></i> Personal Info
                </div>
                <div class="card-tab" onclick="switchTab('security', this)">
                    <i class="bi bi-shield-lock me-1"></i> Change Password
                </div>
            </div>

            <!-- TAB 1: Personal Info -->
            <div id="tab-personal" class="tab-pane active">
                <form action="update-profile" method="post">
                    <input type="hidden" name="action" value="updateInfo">
                    <div class="row g-3">

                        <div class="col-md-6">
                            <div class="field-group">
                                <div class="field-label"><i class="bi bi-person-fill"></i> Full Name</div>
                                <div class="input-icon-wrap">
                                    <i class="bi bi-person"></i>
                                    <input type="text" class="field-input" name="name"
                                           value="<%= username %>" id="nameInput"
                                           placeholder="Your full name" required>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="field-group">
                                <div class="field-label"><i class="bi bi-envelope-fill"></i> Email Address</div>
                                <div class="input-icon-wrap">
                                    <i class="bi bi-envelope"></i>
                                    <input type="email" class="field-input" name="email"
                                           value="<%= email %>" id="emailInput"
                                           placeholder="your@email.com" required>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="field-group">
                                <div class="field-label"><i class="bi bi-telephone-fill"></i> Mobile Number</div>
                                <div class="input-icon-wrap">
                                    <i class="bi bi-telephone"></i>
                                    <input type="tel" class="field-input" name="mobile"
                                           value="<%= mobile %>" id="mobileInput"
                                           placeholder="+91 00000 00000" required>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="field-group">
                                <div class="field-label"><i class="bi bi-geo-alt-fill"></i> City</div>
                                <div class="input-icon-wrap">
                                    <i class="bi bi-geo-alt"></i>
                                    <input type="text" class="field-input" name="city"
                                           value="<%= city %>" id="cityInput"
                                           placeholder="Your city" required>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="field-group">
                                <div class="field-label"><i class="bi bi-droplet-fill"></i> Blood Group</div>
                                <div class="input-icon-wrap">
                                    <i class="bi bi-droplet"></i>
                                    <select class="field-input field-select" name="bloodGroup" id="bloodInput" style="padding-left:2.6rem;">
                                        <% for (String g : new String[]{"A+","A-","B+","B-","AB+","AB-","O+","O-"}) { %>
                                        <option value="<%= g %>" <%= g.equals(bloodGroup) ? "selected":"" %>><%= g %></option>
                                        <% } %>
                                    </select>
                                </div>
                            </div>
                        </div>

                    </div>

                    <div class="d-flex gap-3 align-items-center mt-3 flex-wrap">
                        <button type="submit" class="btn-update">
                            <i class="bi bi-check2-circle"></i> Save Changes
                        </button>
                        <a href="dashboard.jsp" class="btn-cancel">
                            <i class="bi bi-x"></i> Cancel
                        </a>
                        <span id="changeHint" style="font-size:.8rem;color:var(--soft);display:none;">
                            <i class="bi bi-circle-fill" style="color:var(--crimson);font-size:.5rem;vertical-align:middle;"></i>
                            Unsaved changes
                        </span>
                    </div>
                </form>
            </div>

            <!-- TAB 2: Change Password -->
            <div id="tab-security" class="tab-pane">
                <form action="update-profile" method="post">
                    <input type="hidden" name="action" value="changePassword">
                    <div class="row g-3">

                        <div class="col-md-6">
                            <div class="field-group">
                                <div class="field-label"><i class="bi bi-lock-fill"></i> Current Password</div>
                                <div class="input-icon-wrap">
                                    <i class="bi bi-lock"></i>
                                    <input type="password" class="field-input" name="currentPassword"
                                           placeholder="Enter current password" required>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6"></div>

                        <div class="col-md-6">
                            <div class="field-group">
                                <div class="field-label"><i class="bi bi-lock-fill"></i> New Password</div>
                                <div class="input-icon-wrap">
                                    <i class="bi bi-lock"></i>
                                    <input type="password" class="field-input" name="newPassword"
                                           id="newPwd" placeholder="Min 6 characters"
                                           oninput="checkStrength(this.value)" required>
                                </div>
                                <div class="pwd-strength" id="pwdBar"></div>
                                <div class="pwd-hint" id="pwdHint">Enter a new password</div>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="field-group">
                                <div class="field-label"><i class="bi bi-lock-fill"></i> Confirm Password</div>
                                <div class="input-icon-wrap">
                                    <i class="bi bi-lock"></i>
                                    <input type="password" class="field-input" name="confirmPassword"
                                           id="confirmPwd" placeholder="Repeat new password"
                                           oninput="checkMatch()" required>
                                </div>
                                <div class="pwd-hint" id="matchHint"></div>
                            </div>
                        </div>

                    </div>

                    <div class="d-flex gap-3 align-items-center mt-3 flex-wrap">
                        <button type="submit" class="btn-update">
                            <i class="bi bi-shield-check"></i> Update Password
                        </button>
                        <a href="dashboard.jsp" class="btn-cancel">
                            <i class="bi bi-x"></i> Cancel
                        </a>
                    </div>
                </form>
            </div>

        </div><!-- /form-card -->
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    /* ── Tab switching ─────────────────────────── */
    function switchTab(id, el) {
        document.querySelectorAll('.tab-pane').forEach(p => p.classList.remove('active'));
        document.querySelectorAll('.card-tab').forEach(t => t.classList.remove('active'));
        document.getElementById('tab-' + id).classList.add('active');
        el.classList.add('active');
    }

    /* ── Mark unsaved changes ──────────────────── */
    const originals = {};
    document.querySelectorAll('#tab-personal .field-input').forEach(inp => {
        originals[inp.name] = inp.value;
        inp.addEventListener('input', () => {
            const changed = inp.value !== originals[inp.name];
            inp.classList.toggle('changed', changed);
            const anyChanged = Object.keys(originals).some(k => {
                const el = document.querySelector(`[name="${k}"]`);
                return el && el.value !== originals[k];
            });
            document.getElementById('changeHint').style.display = anyChanged ? 'inline' : 'none';
        });
    });

    /* ── Password strength bar ─────────────────── */
    function checkStrength(val) {
        const bar  = document.getElementById('pwdBar');
        const hint = document.getElementById('pwdHint');
        let score = 0;
        if (val.length >= 6)  score++;
        if (val.length >= 10) score++;
        if (/[A-Z]/.test(val)) score++;
        if (/[0-9]/.test(val)) score++;
        if (/[^A-Za-z0-9]/.test(val)) score++;

        const levels = [
            { w:'0%',   bg:'transparent', label:'Enter a new password' },
            { w:'25%',  bg:'#ef4444',     label:'Weak' },
            { w:'50%',  bg:'#f97316',     label:'Fair' },
            { w:'75%',  bg:'#eab308',     label:'Good' },
            { w:'100%', bg:'#22c55e',     label:'Strong 💪' },
        ];
        const lvl = levels[Math.min(score, 4)];
        bar.style.width      = lvl.w;
        bar.style.background = lvl.bg;
        hint.textContent     = lvl.label;
        hint.style.color     = lvl.bg || 'var(--soft)';
    }

    /* ── Password match check ──────────────────── */
    function checkMatch() {
        const p1   = document.getElementById('newPwd').value;
        const p2   = document.getElementById('confirmPwd').value;
        const hint = document.getElementById('matchHint');
        if (!p2) { hint.textContent = ''; return; }
        if (p1 === p2) {
            hint.textContent = '✓ Passwords match';
            hint.style.color = '#22c55e';
        } else {
            hint.textContent = '✗ Passwords do not match';
            hint.style.color = '#ef4444';
        }
    }

    /* ── Toast dismiss ─────────────────────────── */
    const toast = document.getElementById('toast');
    if (toast) setTimeout(() => toast.style.opacity = '0', 3500);

    /* ── Auto-switch to security tab if error on password ── */
    <% if (errorMsg != null && errorMsg.contains("password")) { %>
    switchTab('security', document.querySelectorAll('.card-tab')[1]);
    <% } %>
</script>
</body>
</html>
