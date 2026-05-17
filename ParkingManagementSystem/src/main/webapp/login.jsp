<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login | Smart Parking</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Font -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #0f172a, #1e293b);
            height: 100vh;
        }

        .auth-container {
            height: 100vh;
        }

        /* Left Panel */
        .left-panel {
            color: white;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 60px;
        }

        .left-panel h1 {
            font-weight: 600;
        }

        .left-panel p {
            color: #cbd5e1;
        }

        /* Form Card */
        .form-card {
            background: rgba(255,255,255,0.05);
            backdrop-filter: blur(12px);
            border-radius: 20px;
            padding: 40px;
            color: white;
            box-shadow: 0 20px 40px rgba(0,0,0,0.4);
        }

        .form-control {
            background: rgba(255,255,255,0.08);
            border: none;
            color: white;
            border-radius: 10px;
        }

        .form-control::placeholder {
            color: #94a3b8;
        }

        .form-control:focus {
            background: rgba(255,255,255,0.12);
            box-shadow: none;
            border: 1px solid #6366f1;
            color: white;
        }

        .btn-primary-custom {
            background: #6366f1;
            border: none;
            border-radius: 25px;
        }

        .btn-primary-custom:hover {
            background: #4f46e5;
        }

        .link {
            color: #cbd5e1;
            font-size: 0.9rem;
        }

        .link a {
            color: #6366f1;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="container-fluid auth-container">
    <div class="row h-100">

        <!-- Left -->
        <div class="col-md-6 d-none d-md-flex left-panel">
            <h1>Welcome To Parking Management 👋</h1>
            <p>Login to manage your parking slots efficiently and securely.</p>
        </div>

        <!-- Right -->
        <div class="col-md-6 d-flex align-items-center justify-content-center">

            <div class="form-card col-md-8">

                <h3 class="mb-4 text-center">Login</h3>

                <form action="login" method="post">
                    <div class="mb-3">
                        <input type="email" name="email" class="form-control" placeholder="Email address" required>
                    </div>

                    <div class="mb-3">
                        <input type="password" name="password" class="form-control" placeholder="Password" required>
                    </div>

                    <button class="btn btn-primary-custom w-100 mb-3">Login</button>
                </form>

                <p class="text-center link">
                    Don’t have an account? <a href="signup.jsp">Sign up</a>
                </p>

            </div>

        </div>

    </div>
</div>

</body>
</html>