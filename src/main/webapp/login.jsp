<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>User Login</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<jsp:include page="header.jsp"/>
<div class="container py-5">
  <h3 class="mb-3">User Login</h3>
  <form action="login" method="post" class="row g-3 col-md-6">
    <div class="col-12"><label class="form-label">Email</label><input type="email" name="email" class="form-control" required></div>
    <div class="col-12"><label class="form-label">Password</label><input type="password" name="password" class="form-control" required></div>
    <div class="col-12"><button class="btn btn-primary">Login</button></div>
  </form>
</div>
</body>
</html>
