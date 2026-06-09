<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign In – BloodBridge</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        :root { --crimson:#C0152A;--crimson-deep:#8B0E1D;--crimson-glow:#E8314A;--ivory:#FAF7F2;--charcoal:#1A1A1A;--mid:#4A4A4A;--soft:#9A9A9A;--border:#EDE8E0; }
        * { margin:0;padding:0;box-sizing:border-box; }
        body { font-family:'DM Sans',sans-serif; background:var(--ivory); min-height:100vh; display:flex; flex-direction:column; }

        .navbar { background:rgba(250,247,242,.95); backdrop-filter:blur(16px); border-bottom:1px solid var(--border); padding:.9rem 0; }
        .navbar-brand { font-family:'Playfair Display',serif; font-size:1.5rem; font-weight:900; color:var(--charcoal)!important; }
        .brand-dot { width:8px;height:8px;background:var(--crimson);border-radius:50%;display:inline-block;animation:pulse 2s infinite;margin-right:4px; }
        @keyframes pulse { 0%,100%{transform:scale(1)}50%{transform:scale(1.4);opacity:.7} }

        .auth-wrap { flex:1; display:flex; align-items:center; justify-content:center; padding:3rem 1rem; }
        .auth-card {
            background:#fff; border:1px solid var(--border); border-radius:24px;
            padding:2.5rem; width:100%; max-width:440px;
            box-shadow:0 20px 60px rgba(0,0,0,.06);
        }
        .auth-icon {
            width:60px;height:60px; border-radius:18px;
            background:linear-gradient(135deg,var(--crimson),var(--crimson-glow));
            display:flex;align-items:center;justify-content:center;
            font-size:1.6rem;color:#fff;margin-bottom:1.3rem;
        }
        .auth-title { font-family:'Playfair Display',serif; font-size:1.8rem; font-weight:900; color:var(--charcoal); margin-bottom:.25rem; }
        .auth-sub { font-size:.875rem; color:var(--soft); margin-bottom:2rem; }

        .form-label { font-size:.8rem; font-weight:600; letter-spacing:.4px; text-transform:uppercase; color:var(--mid); }
        .form-control {
            border:1.5px solid var(--border); border-radius:10px; padding:.75rem 1rem;
            font-size:.9rem; transition:border-color .2s, box-shadow .2s;
        }
        .form-control:focus { border-color:var(--crimson); box-shadow:0 0 0 3px rgba(192,21,42,.1); outline:none; }

        .btn-auth {
            background:var(--crimson); color:#fff; font-weight:700; font-size:1rem;
            padding:.85rem; border-radius:12px; border:none; width:100%;
            transition:background .2s, transform .15s;
            display:flex;align-items:center;justify-content:center;gap:.5rem;
        }
        .btn-auth:hover { background:var(--crimson-deep); transform:translateY(-1px); }

        .divider { text-align:center; position:relative; margin:1.5rem 0; }
        .divider::before { content:''; position:absolute; top:50%; left:0; right:0; height:1px; background:var(--border); }
        .divider span { background:#fff; padding:0 .75rem; color:var(--soft); font-size:.8rem; position:relative; }

        .link-auth { color:var(--crimson); text-decoration:none; font-weight:600; }
        .link-auth:hover { color:var(--crimson-deep); text-decoration:underline; }
    </style>
</head>
<body>
<nav class="navbar">
    <div class="container">
        <a class="navbar-brand" href="index.jsp"><span class="brand-dot"></span>BloodBridge</a>
        <a href="register.jsp" class="btn btn-sm" style="background:var(--crimson);color:#fff;border-radius:8px;font-weight:600;">Register</a>
    </div>
</nav>

<div class="auth-wrap">
    <div class="auth-card">
        <div class="auth-icon"><i class="bi bi-droplet-fill"></i></div>
        <h2 class="auth-title">Welcome Back</h2>
        <p class="auth-sub">Sign in to manage your donor profile and availability.</p>

        <% if(request.getParameter("error") != null) { %>
        <div class="alert alert-danger alert-sm py-2 mb-3" style="font-size:.85rem;border-radius:10px;">
            <i class="bi bi-exclamation-circle me-1"></i> Invalid email or password. Please try again.
        </div>
        <% } %>

        <% if("1".equals(request.getParameter("registered"))) { %>
        <div class="alert alert-success alert-sm py-2 mb-3" style="font-size:.85rem;border-radius:10px;">
            <i class="bi bi-check-circle me-1"></i> Registration successful! Please sign in.
        </div>
        <% } %>

        <form action="login" method="post">
            <div class="mb-3">
                <label class="form-label">Email Address</label>
                <input type="email" class="form-control" name="email" placeholder="you@example.com" required>
            </div>
            <div class="mb-4">
                <label class="form-label">Password</label>
                <input type="password" class="form-control" name="password" placeholder="Enter your password" required>
            </div>
            <button type="submit" class="btn-auth">
                <i class="bi bi-box-arrow-in-right"></i> Sign In
            </button>
        </form>

        <div class="divider"><span>New here?</span></div>
        <div class="text-center" style="font-size:.875rem;">
            Don't have an account? <a href="register.jsp" class="link-auth">Register as donor</a>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
