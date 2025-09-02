<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>PMS | Home</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background-color: #f8f9fa;
    }
    .card {
      border-radius: 10px;
      transition: transform 0.2s, box-shadow 0.2s;
    }
    .card:hover {
      transform: translateY(-3px);
      box-shadow: 0 6px 15px rgba(0,0,0,0.1);
    }
    h2 {
      font-weight: 600;
      color: #343a40;
    }
    .btn {
      min-width: 100px;
    }
  </style>
</head>
<body>
  <jsp:include page="header.jsp"/>

  <div class="container py-5">
    <!-- Title Section -->
    <div class="text-center mb-5">
      <h2>Project Management System</h2>
      <p class="text-muted">Manage projects easily as User or Admin</p>
    </div>

    <!-- Cards Section -->
    <div class="row justify-content-center g-4">

      <!-- User Card -->
      <div class="col-md-4">
        <div class="card shadow-sm h-100 text-center">
          <div class="card-body">
            <h5 class="mb-3">User</h5>
            <p class="text-muted small">Register and manage your own projects.</p>
            <a href="register.jsp" class="btn btn-primary btn-sm me-2">Register</a>
            <a href="login.jsp" class="btn btn-outline-primary btn-sm">Login</a>
          </div>
        </div>
      </div>

      <!-- Admin Card -->
      <div class="col-md-4">
        <div class="card shadow-sm h-100 text-center">
          <div class="card-body">
            <h5 class="mb-3">Admin</h5>
            <p class="text-muted small">Login as admin to approve and manage projects.</p>
            <a href="adminLogin.jsp" class="btn btn-danger btn-sm">Admin Login</a>
          </div>
        </div>
      </div>

    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
