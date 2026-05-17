<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Signup | Smart Parking</title>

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

        .btn-success-custom {
            background: #22c55e;
            border: none;
            border-radius: 25px;
        }

        .btn-success-custom:hover {
            background: #16a34a;
        }

        .link {
            color: #cbd5e1;
            font-size: 0.9rem;
        }

        .link a {
            color: #22c55e;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="container-fluid auth-container">
    <div class="row h-100">

        <!-- Left -->
        <div class="col-md-6 d-none d-md-flex left-panel">
            <h1>Create Account 🚀</h1>
            <p>Join Smart Parking and manage your parking easily.</p>
        </div>

        <!-- Right -->
        <div class="col-md-6 d-flex align-items-center justify-content-center">

            <div class="form-card col-md-8">

                <h3 class="mb-4 text-center">Signup</h3>

                <form action="signup" method="post">

                    <div class="mb-3">
                        <input type="text" name="name" class="form-control" placeholder="Full name" required>
                    </div>

                    <div class="mb-3">
                        <input type="email" name="email" class="form-control" placeholder="Email address" required>
                    </div>

                    <div class="mb-3">
                        <input type="password" name="password" class="form-control" placeholder="Password" required>
                    </div>

                    <button class="btn btn-success-custom w-100 mb-3">Create Account</button>

                </form>

                <p class="text-center link">
                    Already have an account? <a href="login.jsp">Login</a>
                </p>

            </div>

        </div>

    </div>
</div>

</body>
</html>