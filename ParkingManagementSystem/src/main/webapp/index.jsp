<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Smart Parking System</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Font -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary: #6366f1;
            --dark: #0f172a;
            --card: rgba(255,255,255,0.06);
            --text-light: #cbd5e1;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: var(--dark);
            color: white;
        }

        /* Navbar */
/* Navbar - Sticky Professional */
.custom-navbar {
    height: 70px;
    background: rgba(15, 23, 42, 0.85);
    backdrop-filter: blur(12px);
    border-bottom: 1px solid rgba(255,255,255,0.08);
    transition: all 0.3s ease;
    z-index: 999;
}

/* Brand */
.navbar-brand {
    font-weight: 600;
    font-size: 1.3rem;
    letter-spacing: 0.4px;
}

/* Buttons */
.navbar .btn {
    border-radius: 20px;
    padding: 5px 14px;
    font-size: 0.9rem;
}

/* Fix content hidden under navbar */
body {
    padding-top: 80px;
}

        /* Hero */
        .hero {
            min-height: 92vh;
            display: flex;
            align-items: center;
        }

        .hero h1 {
            font-size: 3.2rem;
            font-weight: 600;
            line-height: 1.2;
        }

        .hero p {
            color: var(--text-light);
            max-width: 500px;
            margin: 20px 0 30px;
        }

        .btn-primary-custom {
            background: var(--primary);
            border: none;
            border-radius: 30px;
            padding: 10px 26px;
        }

        .btn-primary-custom:hover {
            background: #4f46e5;
        }

        .btn-outline-light {
            border-radius: 30px;
        }

        /* Glass Card */
        .glass-card {
            background: var(--card);
            border-radius: 20px;
            padding: 30px;
            backdrop-filter: blur(14px);
            border: 1px solid rgba(255,255,255,0.08);
            box-shadow: 0 20px 50px rgba(0,0,0,0.4);
        }

        /* Slots */
        .slot {
            background: #1e293b;
            padding: 15px;
            border-radius: 10px;
            text-align: center;
            color: #94a3b8;
            font-weight: 500;
        }

        .slot.active {
            background: var(--primary);
            color: #fff;
        }

/* Features Section - Improved */
.features {
    padding: 90px 0;
    background: linear-gradient(to bottom, #f1f5f9, #e2e8f0);
    color: #0f172a;
}

/* Feature Card - Enhanced */
.feature-card {
    border-radius: 18px;
    padding: 30px;
    background: white;
    transition: all 0.35s ease;
    box-shadow: 0 8px 25px rgba(0,0,0,0.05);
    position: relative;
    overflow: hidden;
}

/* Hover Effect (Professional Elevation) */
.feature-card:hover {
    transform: translateY(-12px) scale(1.02);
    box-shadow: 
        0 20px 40px rgba(0,0,0,0.12),
        0 8px 16px rgba(0,0,0,0.08);
}

/* Optional subtle glow line (premium touch) */
.feature-card::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 4px;
    background: linear-gradient(to right, #6366f1, #22c55e);
    opacity: 0;
    transition: 0.3s;
}

.feature-card:hover::before {
    opacity: 1;
}

        /* Footer */
        footer {
            background: #020617;
            color: #94a3b8;
            padding: 20px;
            text-align: center;
            font-size: 0.9rem;
        }
    </style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark fixed-top custom-navbar">
    <div class="container">
        <a class="navbar-brand" href="#">
            <i class="bi bi-car-front-fill"></i> Smart Parking
        </a>

        <div class="d-flex align-items-center">
            <a href="login.jsp" class="btn btn-outline-light btn-sm me-2">Login</a>
            <a href="signup.jsp" class="btn btn-primary-custom btn-sm">Signup</a>
        </div>
    </div>
</nav>

<!-- Hero -->
<section class="hero">
    <div class="container">
        <div class="row align-items-center">

            <!-- Left Content -->
            <div class="col-md-6">
                <h1>Smart Parking for Modern Cities</h1>
                <p>
                    Seamlessly find, book, and manage parking slots with a system designed for efficiency and real-time control.
                </p>

                <a href="signup.jsp" class="btn btn-primary-custom me-3">Get Started</a>
                <a href="login.jsp" class="btn btn-outline-light">Login</a>
            </div>

            <!-- Right Visual -->
            <div class="col-md-6 mt-5 mt-md-0">
                <div class="glass-card">

                    <h6 class="mb-3 text-light">Live Parking Status</h6>

                    <div class="row g-3 mb-3">
                        <div class="col-4"><div class="slot">P1</div></div>
                        <div class="col-4"><div class="slot active">P2</div></div>
                        <div class="col-4"><div class="slot">P3</div></div>
                    </div>

                    <div class="d-flex align-items-center text-success">
                        <i class="bi bi-check-circle-fill me-2"></i>
                        <small>Slot P2 available for booking</small>
                    </div>

                </div>
            </div>

        </div>
    </div>
</section>

<!-- Features -->
<section class="features text-center">
    <div class="container">
        <h2 class="mb-5 fw-semibold">Why Choose Smart Parking?</h2>

        <div class="row">

            <div class="col-md-4 mb-4">
                <div class="feature-card">
                    <div class="feature-icon text-primary">
                        <i class="bi bi-lightning-charge-fill"></i>
                    </div>
                    <h5>Instant Booking</h5>
                    <p>Reserve parking slots quickly with minimal effort.</p>
                </div>
            </div>

            <div class="col-md-4 mb-4">
                <div class="feature-card">
                    <div class="feature-icon text-success">
                        <i class="bi bi-shield-lock-fill"></i>
                    </div>
                    <h5>Secure Access</h5>
                    <p>Robust authentication ensures your data safety.</p>
                </div>
            </div>

            <div class="col-md-4 mb-4">
                <div class="feature-card">
                    <div class="feature-icon text-danger">
                        <i class="bi bi-geo-alt-fill"></i>
                    </div>
                    <h5>Real-Time Updates</h5>
                    <p>Monitor parking availability instantly.</p>
                </div>
            </div>

        </div>
    </div>
</section>

<!-- Footer -->
<footer>
    © 2026 Smart Parking System • Perv.dev
</footer>

</body>
</html>