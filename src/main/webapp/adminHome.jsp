<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>


<!DOCTYPE html>
<html>
<head>
  <title>Admin Dashboard</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<jsp:include page="header.jsp"/>
<div class="container py-4">
  <h4 class="mb-3">All Projects</h4>
  <c:if test="${empty allProjects}">
    <div class="alert alert-info">No projects yet.</div>
  </c:if>
  <c:if test="${not empty allProjects}">
  <table class="table table-striped table-bordered">
    <thead>
      <tr><th>ID</th><th>Name</th><th>UserId</th><th>Category</th><th>Status</th><th>Comments</th><th>Actions</th></tr>
    </thead>
    <tbody>
      <c:forEach var="p" items="${allProjects}">
        <tr>
          <td>${p.id}</td>
          <td>${p.name}</td>
          <td>${p.user.id}</td>
          <td>${p.category}</td>
          <td>
            <c:choose>
              <c:when test="${p.status == 'A'}">Approved</c:when>
              <c:when test="${p.status == 'D'}">Disapproved</c:when>
              <c:otherwise>Pending</c:otherwise>
            </c:choose>
          </td>
          <td>${p.comments}</td>
          <td>
            <form action="adminProject" method="post" class="d-inline">
              <input type="hidden" name="id" value="${p.id}">
              <input type="hidden" name="action" value="approve">
              <button class="btn btn-sm btn-success">Approve</button>
            </form>
            <form action="adminProject" method="post" class="d-inline">
              <input type="hidden" name="id" value="${p.id}">
              <input type="hidden" name="action" value="reject">
              <button class="btn btn-sm btn-warning">Reject</button>
            </form>
            <form action="adminProject" method="post" class="d-inline">
              <input type="hidden" name="id" value="${p.id}">
              <input type="text" name="comments" placeholder="Add comment" class="form-control form-control-sm d-inline" style="width:180px;">
              <input type="hidden" name="action" value="comment">
              <button class="btn btn-sm btn-secondary">Save</button>
            </form>
          </td>
        </tr>
      </c:forEach>
    </tbody>
  </table>
  </c:if>
</div>
</body>
</html>
