<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, com.parking.model.Booking" %>

<%
    List<Booking> bookings = (List<Booking>) request.getAttribute("bookingList");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>My Bookings</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Font -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        :root {
            --dark: #0f172a;
            --card: #1e293b;
            --text-light: #94a3b8;
            --primary: #6366f1;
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

        .navbar a {
            color: #cbd5e1;
            text-decoration: none;
            font-weight: 500;
        }

        .navbar a:hover {
            color: white;
        }

        /* Container */
        .main {
            padding: 40px 0;
        }

        /* Card */
        .data-card {
            background: var(--card);
            border-radius: 18px;
            padding: 25px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.4);
        }

        /* Table */
        .table {
            color: white;
            border-collapse: separate;
            border-spacing: 0 10px;
        }

        .table thead th {
            border: none;
            font-weight: 500;
            color: var(--text-light);
        }

        .table tbody tr {
            background: #020617;
            transition: 0.3s;
        }

        .table tbody tr:hover {
            background: #1e293b;
        }

        .table td {
            border: none;
            padding: 15px;
        }

        /* Badge */
        .badge-type {
            background: #6366f1;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 40px;
            color: var(--text-light);
        }

        .empty-state i {
            font-size: 2rem;
            margin-bottom: 10px;
        }

    </style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-dark px-4">
    <div class="container-fluid d-flex justify-content-between">

        <a href="userDashboard.jsp">
            <i class="bi bi-arrow-left"></i> Back
        </a>

        <span>
            <i class="bi bi-card-list"></i> My Bookings
        </span>

    </div>
</nav>

<!-- Main -->
<div class="container main">

    <div class="data-card">

        <div class="d-flex justify-content-between align-items-center mb-4">
            <h5 class="mb-0">Booking History</h5>
        </div>

        <!-- Empty -->
        <%
            if (bookings == null || bookings.isEmpty()) {
        %>

        <div class="empty-state">
            <i class="bi bi-inbox"></i>
            <p>No bookings found</p>
        </div>

        <%
            } else {
        %>

        <!-- Table -->
        <div class="table-responsive">
            <table class="table">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Vehicle</th>
                        <th>Number</th>
                        <th>Days</th>
                        <th>Amount</th>
                    </tr>
                </thead>

                <tbody>

                <%
                    for (Booking b : bookings) {
                %>

                <tr>
                    <td>#<%= b.getId() %></td>

                    <td>
                        <span class="badge-type">
                            <%= b.getVehicleType() %>
                        </span>
                    </td>

                    <td><%= b.getVehicleNumber() %></td>

                    <td><%= b.getNoOfDays() %></td>

                    <td>₹ <%= b.getAmount() %></td>
                </tr>

                <%
                    }
                %>

                </tbody>

            </table>
        </div>

        <%
            }
        %>

    </div>

</div>

</body>
</html>