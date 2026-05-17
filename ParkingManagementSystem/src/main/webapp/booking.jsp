<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Book Parking</title>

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

        .navbar a {
            color: #cbd5e1;
            text-decoration: none;
        }

        .navbar a:hover {
            color: white;
        }

        /* Layout */
        .main {
            padding: 50px 0;
        }

        /* Card */
        .booking-card {
            background: var(--card);
            border-radius: 18px;
            padding: 30px;
            box-shadow: 0 25px 60px rgba(0,0,0,0.5);
        }

        /* Inputs */
        .form-control, .form-select {
            background: #020617;
            border: 1px solid rgba(255,255,255,0.05);
            color: white;
            border-radius: 10px;
            padding: 10px;
        }

        .form-control::placeholder {
            color: var(--text-light);
        }

        .form-control:focus, .form-select:focus {
            background: #020617;
            color: white;
            border: 1px solid var(--primary);
            box-shadow: none;
        }

        label {
            color: var(--text-light);
            font-size: 0.85rem;
        }

        /* Button */
        .btn-primary-custom {
            background: var(--primary);
            border: none;
            border-radius: 25px;
            padding: 10px;
        }

        .btn-primary-custom:hover {
            background: #4f46e5;
        }

        /* Alert */
        .alert-custom {
            background: rgba(220,38,38,0.15);
            border: 1px solid rgba(220,38,38,0.3);
            color: #fca5a5;
            border-radius: 10px;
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
            <i class="bi bi-p-square"></i> Book Parking
        </span>

    </div>
</nav>

<!-- Main -->
<div class="container main">

    <div class="col-md-5 mx-auto">

        <div class="booking-card">

            <h5 class="mb-4 text-center">
                <i class="bi bi-car-front-fill"></i> Parking Booking
            </h5>

            <!-- Message -->
            <%
                String message = (String) request.getAttribute("message");
                if (message != null) {
            %>
                <div class="alert alert-custom text-center">
                    <%= message %>
                </div>
            <%
                }
            %>

            <!-- Form -->
            <form action="<%= request.getContextPath() %>/book" method="post">

                <!-- Vehicle Type -->
                <div class="mb-3">
                    <label>Vehicle Type</label>
                    <select name="vehicleType" class="form-select" required>
                        <option value="">Select vehicle type</option>
                        <option value="car">Car</option>
                        <option value="bike">Bike</option>
                    </select>
                </div>

                <!-- Vehicle Number -->
                <div class="mb-3">
                    <label>Vehicle Number</label>
                    <input type="text" name="vehicleNumber" class="form-control"
                           placeholder="e.g. TS09AB1234" required>
                </div>

                <!-- Days -->
                <div class="mb-4">
                    <label>Number of Days</label>
                    <input type="number" name="noOfDays" class="form-control" min="1" required>
                </div>

                <!-- Submit -->
                <button class="btn btn-primary-custom w-100">
                    <i class="bi bi-check-circle"></i> Confirm Booking
                </button>

            </form>

        </div>

    </div>

</div>

</body>
</html>