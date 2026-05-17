<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.parking.model.User" %>

<%
User user = (User) session.getAttribute("user");
if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>User Dashboard</title>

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
            --card: #1e293b;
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

        .user-name {
            color: var(--text-light);
            font-size: 0.9rem;
        }

        /* Container spacing */
        .main {
            padding: 40px 0;
        }

        /* Welcome Card */
        .welcome-card {
            background: linear-gradient(135deg, #6366f1, #4f46e5);
            border-radius: 18px;
            padding: 35px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.4);
        }

        .welcome-card h2 {
            font-weight: 600;
        }

        .welcome-card p {
            color: #e0e7ff;
            margin-top: 5px;
        }

        /* Action Cards */
        .action-card {
            background: var(--card);
            border-radius: 18px;
            padding: 30px;
            text-align: center;
            transition: all 0.3s ease;
            height: 100%;
            border: 1px solid rgba(255,255,255,0.05);
        }

        .action-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.5);
        }

        .action-icon {
            font-size: 2.5rem;
            margin-bottom: 15px;
        }

        .action-card h4 {
            margin-bottom: 10px;
        }

        .action-card p {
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

        /* Logout */
        .btn-logout {
            border-radius: 20px;
            font-size: 0.8rem;
            padding: 5px 12px;
        }
    </style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-dark px-4">
    <div class="container-fluid">

        <span class="navbar-brand">
            <i class="bi bi-car-front-fill"></i> Smart Parking
        </span>

        <div class="d-flex align-items-center">
            <span class="user-name me-3">
                <i class="bi bi-person-circle"></i> <%= user.getName() %>
            </span>

            <a href="login.jsp" class="btn btn-danger btn-sm btn-logout">
                <i class="bi bi-box-arrow-right"></i>
            </a>
        </div>

    </div>
</nav>

<!-- Main -->
<div class="container main">

    <!-- Welcome -->
    <div class="welcome-card mb-4">
        <h2>Welcome back, <%= user.getName() %></h2>
        <p>Manage your parking bookings efficiently from your dashboard.</p>
    </div>

    <!-- Actions -->
    <div class="row g-4">

        <!-- Book -->
        <div class="col-md-6">
            <div class="action-card">
                <div class="action-icon text-primary">
                    <i class="bi bi-p-square-fill"></i>
                </div>
                <h4>Book Parking</h4>
                <p>Reserve a parking slot quickly and easily.</p>

                <a href="booking.jsp" class="btn btn-primary-custom btn-custom mt-2">
                    <i class="bi bi-plus-circle"></i> Book Now
                </a>
            </div>
        </div>

        <!-- View -->
        <div class="col-md-6">
            <div class="action-card">
                <div class="action-icon text-success">
                    <i class="bi bi-card-list"></i>
                </div>
                <h4>My Bookings</h4>
                <p>View and manage all your bookings.</p>

                <a href="<%= request.getContextPath() %>/viewBookings"
                   class="btn btn-success btn-custom mt-2">
                    <i class="bi bi-eye"></i> View
                </a>
            </div>
        </div>

    </div>

</div>

</body>
</html>