<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register – BloodBridge</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        :root { --crimson:#C0152A;--crimson-deep:#8B0E1D;--crimson-glow:#E8314A;--ivory:#FAF7F2;--charcoal:#1A1A1A;--mid:#4A4A4A;--soft:#9A9A9A;--border:#EDE8E0; }
        * { margin:0;padding:0;box-sizing:border-box; }
        body { font-family:'DM Sans',sans-serif; background:var(--ivory); min-height:100vh; display:flex; flex-direction:column; }

        .navbar { background:rgba(250,247,242,.95);backdrop-filter:blur(16px);border-bottom:1px solid var(--border);padding:.9rem 0; }
        .navbar-brand { font-family:'Playfair Display',serif;font-size:1.5rem;font-weight:900;color:var(--charcoal)!important; }
        .brand-dot { width:8px;height:8px;background:var(--crimson);border-radius:50%;display:inline-block;animation:pulse 2s infinite;margin-right:4px; }
        @keyframes pulse { 0%,100%{transform:scale(1)}50%{transform:scale(1.4);opacity:.7} }

        .page-wrap { flex:1;padding:3rem 1rem; }
        .form-card {
            background:#fff;border:1px solid var(--border);border-radius:24px;
            padding:2.5rem;max-width:600px;margin:0 auto;
            box-shadow:0 20px 60px rgba(0,0,0,.06);
        }
        .auth-icon {
            width:60px;height:60px;border-radius:18px;
            background:linear-gradient(135deg,var(--crimson),var(--crimson-glow));
            display:flex;align-items:center;justify-content:center;
            font-size:1.6rem;color:#fff;margin-bottom:1.3rem;
        }
        .auth-title { font-family:'Playfair Display',serif;font-size:1.8rem;font-weight:900;color:var(--charcoal);margin-bottom:.25rem; }
        .auth-sub { font-size:.875rem;color:var(--soft);margin-bottom:2rem; }

        .form-label { font-size:.8rem;font-weight:600;letter-spacing:.4px;text-transform:uppercase;color:var(--mid); }
        .form-control,.form-select {
            border:1.5px solid var(--border);border-radius:10px;padding:.75rem 1rem;
            font-size:.9rem;transition:border-color .2s,box-shadow .2s;
        }
        .form-control:focus,.form-select:focus { border-color:var(--crimson);box-shadow:0 0 0 3px rgba(192,21,42,.1);outline:none; }

        .section-divider {
            font-size:.72rem;font-weight:700;letter-spacing:1.2px;text-transform:uppercase;
            color:var(--soft);margin:1.5rem 0 1rem;padding-bottom:.5rem;
            border-bottom:1px solid var(--border);
        }

        .btn-auth {
            background:var(--crimson);color:#fff;font-weight:700;font-size:1rem;
            padding:.85rem;border-radius:12px;border:none;width:100%;
            transition:background .2s,transform .15s;
            display:flex;align-items:center;justify-content:center;gap:.5rem;
        }
        .btn-auth:hover { background:var(--crimson-deep);transform:translateY(-1px); }

        .link-auth { color:var(--crimson);text-decoration:none;font-weight:600; }
        .link-auth:hover { color:var(--crimson-deep);text-decoration:underline; }

        .avail-options { display:flex;gap:1rem; }
        .avail-opt {
            flex:1;border:1.5px solid var(--border);border-radius:10px;padding:.8rem;
            text-align:center;cursor:pointer;transition:all .2s;font-size:.875rem;font-weight:600;
        }
        .avail-opt input { display:none; }
        .avail-opt:has(input:checked) { border-color:var(--crimson);background:rgba(192,21,42,.06);color:var(--crimson); }
        .avail-opt:hover { border-color:var(--crimson); }
    </style>
</head>
<body>
<nav class="navbar">
    <div class="container">
        <a class="navbar-brand" href="index.jsp"><span class="brand-dot"></span>BloodBridge</a>
        <a href="login.jsp" class="btn btn-sm" style="border:1.5px solid var(--border);border-radius:8px;font-weight:600;">Sign In</a>
    </div>
</nav>

<div class="page-wrap">
    <div class="form-card">
        <div class="auth-icon"><i class="bi bi-heart-fill"></i></div>
        <h2 class="auth-title">Become a Donor</h2>
        <p class="auth-sub">Register to save lives. Your information helps us connect you with recipients in need.</p>

        <form action="register" method="post">
            <div class="section-divider">Personal Information</div>
            <div class="row g-3">
                <div class="col-md-6">
                    <label class="form-label">Full Name</label>
                    <input type="text" class="form-control" name="name" placeholder="John Doe" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Email Address</label>
                    <input type="email" class="form-control" name="email" placeholder="you@example.com" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Password</label>
                    <input type="password" class="form-control" name="password" placeholder="Create a strong password" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Mobile Number</label>
                    <input type="tel" class="form-control" name="mobile" placeholder="+91 00000 00000" required>
                </div>
            </div>

            <div class="section-divider">Donor Details</div>
            <div class="row g-3">
                <div class="col-md-6">
                    <label class="form-label">Blood Group</label>
                    <select class="form-select" name="blood" required>
                        <option value="" disabled selected>Select Blood Group</option>
                        <option value="A+">A+</option>
                        <option value="A-">A-</option>
                        <option value="B+">B+</option>
                        <option value="B-">B-</option>
                        <option value="AB+">AB+</option>
                        <option value="AB-">AB-</option>
                        <option value="O+">O+</option>
                        <option value="O-">O-</option>
                    </select>
                </div>
                <div class="col-md-6">
                    <label class="form-label">City</label>
                    <input type="text" class="form-control" name="city" placeholder="Your city" required>
                </div>
                <div class="col-12">
                    <label class="form-label">Availability</label>
                    <div class="avail-options">
                        <label class="avail-opt">
                            <input type="radio" name="availability" value="Yes" checked>
                            <i class="bi bi-check-circle-fill d-block mb-1" style="font-size:1.2rem;color:var(--crimson);"></i>
                            Yes, I'm Available
                        </label>
                        <label class="avail-opt">
                            <input type="radio" name="availability" value="No">
                            <i class="bi bi-x-circle-fill d-block mb-1" style="font-size:1.2rem;color:var(--soft);"></i>
                            Not Right Now
                        </label>
                    </div>
                </div>
            </div>

            <div class="mt-4">
                <button type="submit" class="btn-auth">
                    <i class="bi bi-person-plus-fill"></i> Register as Donor
                </button>
            </div>
        </form>

        <div class="text-center mt-3" style="font-size:.875rem;">
            Already a donor? <a href="login.jsp" class="link-auth">Sign in here</a>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
