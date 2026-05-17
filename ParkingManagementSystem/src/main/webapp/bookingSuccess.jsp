<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Booking Success</title>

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
            --primary: #6366f1;
            --success: #22c55e;
            --text-light: #94a3b8;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: var(--dark);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }

        /* Card */
        .success-card {
            background: var(--card);
            border-radius: 20px;
            padding: 40px;
            text-align: center;
            box-shadow: 0 25px 60px rgba(0,0,0,0.5);
            max-width: 420px;
            width: 100%;
        }

        /* Icon */
        .success-icon {
            font-size: 3.5rem;
            color: var(--success);
            margin-bottom: 15px;
        }

        h3 {
            font-weight: 600;
        }

        p {
            color: var(--text-light);
        }

        /* Amount Box */
        .amount-box {
            background: rgba(255,255,255,0.05);
            border-radius: 12px;
            padding: 15px;
            margin-top: 20px;
        }

        .amount-box h4 {
            margin: 0;
            color: var(--success);
        }

        /* Buttons */
        .btn-primary-custom {
            background: var(--primary);
            border: none;
            border-radius: 25px;
        }

        .btn-primary-custom:hover {
            background: #4f46e5;
        }

        .btn-success-custom {
            background: var(--success);
            border: none;
            border-radius: 25px;
        }

        .btn-success-custom:hover {
            background: #16a34a;
        }

        .btn-group-custom .btn {
            padding: 10px 18px;
            font-size: 0.9rem;
        }

    </style>
</head>

<body>

<div class="success-card">

    <!-- Icon -->
    <i class="bi bi-check-circle-fill success-icon"></i>

    <!-- Message -->
    <h3>Booking Confirmed</h3>
    <p>Your parking slot has been successfully reserved.</p>

    <!-- Amount -->
    <%
        Double amount = (Double) request.getAttribute("amount");
        if (amount != null) {
    %>
        <div class="amount-box">
            <small class="text-light">Total Amount</small>
            <h4>₹ <%= amount %></h4>
        </div>
    <%
        }
    %>

    <!-- Buttons -->
    <div class="mt-4 d-flex justify-content-center gap-2 btn-group-custom">

        <a href="userDashboard.jsp" class="btn btn-primary-custom">
            <i class="bi bi-house"></i> Dashboard
        </a>

        <a href="booking.jsp" class="btn btn-success-custom">
            <i class="bi bi-plus-circle"></i> Book Again
        </a>

    </div>

</div>

</body>
</html>