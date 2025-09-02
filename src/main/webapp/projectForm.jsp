<%@ page import="com.pms.dao.ProjectDao,com.pms.entity.Project" %>


<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>Project Form</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<jsp:include page="header.jsp"/>
<div class="container py-4">
  <h4 class="mb-3">Project</h4>
  <%
    String idStr = request.getParameter("id");
    Project edit = null;
    if (idStr != null) {
        try { edit = new ProjectDao().findById(Integer.parseInt(idStr)); } catch(Exception e) {}
    }
  %>
  <form action="project" method="post" class="row g-3">
    <input type="hidden" name="action" value="<%= (edit==null?"add":"update") %>">
    <input type="hidden" name="id" value="<%= (edit==null?"":edit.getId()) %>">

    <div class="col-md-6">
      <label class="form-label">Name</label>
      <input name="name" class="form-control" value="<%= (edit==null?"":edit.getName()) %>" required>
    </div>
    <div class="col-md-6">
      <label class="form-label">Category</label>
      <input name="category" class="form-control" value="<%= (edit==null?"":edit.getCategory()) %>" required>
    </div>
    <div class="col-12">
      <label class="form-label">Description</label>
      <textarea name="description" class="form-control" rows="4" required><%= (edit==null?"":edit.getDescription()) %></textarea>
    </div>

    <div class="col-12">
      <button class="btn btn-primary"><%= (edit==null?"Save Project":"Update Project") %></button>
      <a href="userHome" class="btn btn-secondary">Back</a>
    </div>
  </form>
</div>
</body>
</html>
