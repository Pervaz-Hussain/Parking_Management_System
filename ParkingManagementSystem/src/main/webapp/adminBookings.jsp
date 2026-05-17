<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.parking.model.BookingDetails" %>

<%
    List<BookingDetails> bookingList =
        (List<BookingDetails>) request.getAttribute("bookingList");
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <title>Admin - All Bookings</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>

        body {
            background-color: #f4f6f9;
        }

        .navbar {
            background-color: #212529;
        }

        .card {
            border-radius: 15px;
        }

        .table th {
            vertical-align: middle;
        }

        .table td {
            vertical-align: middle;
        }

        .admin-title {
            font-weight: bold;
            color: #212529;
        }

    </style>

</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-dark">

    <div class="container-fluid px-4">

        <a href="adminDashboard.jsp" class="navbar-brand">
            <i class="fa-solid fa-arrow-left"></i> Back
        </a>

        <span class="text-white">
            <i class="fa-solid fa-user-shield"></i>
            Admin Panel
        </span>

    </div>

</nav>

<div class="container mt-5">

    <div class="card shadow p-4">

        <h2 class="text-center mb-4 admin-title">
            <i class="fa-solid fa-car"></i>
            All Parking Bookings
        </h2>

        <%
            if (bookingList == null || bookingList.isEmpty()) {
        %>

            <div class="alert alert-warning text-center">
                No bookings found 🚫
            </div>

        <%
            } else {
        %>

        <!-- Table -->
        <div class="table-responsive">

            <table class="table table-bordered table-hover text-center align-middle">

                <thead class="table-dark">

                    <tr>
                        <th>Booking ID</th>
                        <th>User Name</th>
                        <th>Email</th>
                        <th>Vehicle Type</th>
                        <th>Vehicle Number</th>
                        <th>Days</th>
                        <th>Amount (₹)</th>
                        <th>Booking Date</th>
                    </tr>

                </thead>

                <tbody>

                <%
                    for (BookingDetails b : bookingList) {
                %>

                    <tr>

                        <td><%= b.getBookingId() %></td>

                        <td>
                            <i class="fa-solid fa-user"></i>
                            <%= b.getUserName() %>
                        </td>

                        <td><%= b.getEmail() %></td>

                        <td>
                            <span class="badge bg-primary">
                                <%= b.getVehicleType() %>
                            </span>
                        </td>

                        <td><%= b.getVehicleNumber() %></td>

                        <td><%= b.getNoOfDays() %></td>

                        <td>
                            <strong>₹ <%= b.getAmount() %></strong>
                        </td>

                        <td><%= b.getBookingDate() %></td>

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