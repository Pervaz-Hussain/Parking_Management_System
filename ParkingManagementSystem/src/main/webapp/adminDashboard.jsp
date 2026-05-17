<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Admin Dashboard</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        :root {
            --dark: #0f172a;
            --card: #1e293b;
            --primary: #6366f1;
            --warning: #f59e0b;
            --danger: #ef4444;
            --text-light: #94a3b8;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: var(--dark);
            color: white;
        }

        /* Navbar */
        .navbar {
            height: 70px;
            background: rgba(15, 23, 42, 0.9);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(255,255,255,0.05);
        }

        .navbar-brand {
            font-weight: 600;
            font-size: 1.2rem;
        }

        /* Main */
        .main {
            padding: 40px 0;
        }

        /* Welcome Banner */
        .welcome-banner {
            background: linear-gradient(135deg, #6366f1, #4f46e5);
            border-radius: 18px;
            padding: 35px;
            margin-bottom: 30px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.4);
        }

        .welcome-banner h2 {
            font-weight: 600;
            margin-bottom: 8px;
        }

        .welcome-banner p {
            color: #e0e7ff;
            margin: 0;
        }

        /* Cards */
        .admin-card {
            background: var(--card);
            border-radius: 18px;
            padding: 30px;
            text-align: center;
            transition: all 0.3s ease;
            height: 100%;
            border: 1px solid rgba(255,255,255,0.05);
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }

        .admin-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 25px 50px rgba(0,0,0,0.45);
        }

        .admin-icon {
            font-size: 2.5rem;
            margin-bottom: 15px;
        }

        .admin-card p {
            color: var(--text-light);
            font-size: 0.9rem;
        }

        /* Buttons */
        .btn-custom {
            border-radius: 25px;
            padding: 8px 20px;
            font-size: 0.9rem;
        }

        .btn-primary-custom {
            background: var(--primary);
            border: none;
        }

        .btn-primary-custom:hover {
            background: #4f46e5;
        }

        .btn-warning-custom {
            background: var(--warning);
            border: none;
            color: black;
        }

        .btn-warning-custom:hover {
            background: #d97706;
            color: white;
        }

        /* Logout */
        .btn-logout {
            border-radius: 20px;
            padding: 6px 14px;
            font-size: 0.85rem;
        }

    </style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-dark px-4">
    <div class="container-fluid">

        <span class="navbar-brand">
            <i class="bi bi-speedometer2"></i> Admin Panel
        </span>

        <a href="login.jsp" class="btn btn-danger btn-sm btn-logout">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>

    </div>
</nav>

<!-- Main -->
<div class="container main">

    <!-- Welcome Banner -->
    <div class="welcome-banner">
        <h2>Welcome, Admin</h2>
        <p>Manage bookings, monitor users, and control the parking system efficiently.</p>
    </div>

    <!-- Cards -->
    <div class="row g-4">

        <!-- View Bookings -->
        <div class="col-md-4">
            <div class="admin-card">

                <div class="admin-icon text-primary">
                    <i class="bi bi-card-list"></i>
                </div>

                <h4>View Bookings</h4>

                <p>
                    Access and monitor all parking bookings made by users.
                </p>

                <a href="<%= request.getContextPath() %>/adminBookings"
                   class="btn btn-primary-custom btn-custom mt-2">
                    <i class="bi bi-eye"></i> View
                </a>

            </div>
        </div>

        <!-- Manage Users -->
        <div class="col-md-4">
            <div class="admin-card">

                <div class="admin-icon text-warning">
                    <i class="bi bi-people-fill"></i>
                </div>

                <h4>Manage Users</h4>

                <p>
                    Add, manage, and monitor user accounts and permissions.
                </p>

                <a href="#"
                   class="btn btn-warning-custom btn-custom mt-2 disabled">
                    <i class="bi bi-clock-history"></i> Coming Soon
                </a>

            </div>
        </div>

    </div>

</div>

</body>
</html>