<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>


<!DOCTYPE html>
<html>
<head>
  <title>User Dashboard</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<jsp:include page="header.jsp"/>
<div class="container py-4">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h4>Your Projects</h4>
    <a href="projectForm.jsp" class="btn btn-success btn-sm">+ Upload Project</a>
  </div>

  <c:if test="${empty projects}">
    <div class="alert alert-info">No projects yet. Click "Upload Project" to add one.</div>
  </c:if>

  <c:if test="${not empty projects}">
  <table class="table table-striped table-bordered">
    <thead>
      <tr>
        <th>ID</th><th>Name</th><th>Category</th><th>Status</th><th>Comments</th><th>Created</th><th>Actions</th>
      </tr>
    </thead>
    <tbody>
      <c:forEach var="p" items="${projects}">
        <tr>
          <td>${p.id}</td>
          <td>${p.name}</td>
          <td>${p.category}</td>
          <td>
            <c:choose>
              <c:when test="${p.status == 'A'}">Approved</c:when>
              <c:when test="${p.status == 'D'}">Disapproved</c:when>
              <c:otherwise>Pending</c:otherwise>
            </c:choose>
          </td>
          <td>${p.comments}</td>
          <td>${p.createdAt}</td>
          <td>
            <a href="projectForm.jsp?id=${p.id}" class="btn btn-sm btn-primary">Edit</a>
            <a href="project?action=delete&id=${p.id}" class="btn btn-sm btn-danger" onclick="return confirm('Delete this project?');">Delete</a>
          </td>
        </tr>
      </c:forEach>
    </tbody>
  </table>
  </c:if>
</div>
</body>
</html>
