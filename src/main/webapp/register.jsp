<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>User Registration</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<jsp:include page="header.jsp"/>
<div class="container py-5">
  <h3 class="mb-3">User Registration</h3>
  <form action="register" method="post" class="row g-3">
    <div class="col-md-6"><label class="form-label">Name</label><input name="name" class="form-control" required></div>
    <div class="col-md-6"><label class="form-label">Email</label><input type="email" name="email" class="form-control" required></div>
    <div class="col-md-4"><label class="form-label">Date of Birth</label><input type="date" name="dob" class="form-control" required></div>
    <div class="col-md-4"><label class="form-label">Location</label><input name="location" class="form-control" required></div>
    <div class="col-md-4"><label class="form-label">Gender</label>
      <select name="gender" class="form-select" required>
        <option value="">Choose...</option>
        <option>Male</option><option>Female</option><option>Other</option>
      </select>
    </div>
    <div class="col-md-6"><label class="form-label">Mobile</label><input name="mobile" class="form-control" required></div>
    <div class="col-md-6"><label class="form-label">Password</label><input type="password" name="password" class="form-control" required></div>
    <div class="col-12">
      <button class="btn btn-primary">Register</button>
      <a class="btn btn-link" href="login.jsp">Already have account? Login</a>
    </div>
  </form>
</div>
</body>
</html>
