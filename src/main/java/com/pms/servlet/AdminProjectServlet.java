package com.pms.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.pms.dao.ProjectDao;
import com.pms.entity.Project;

@WebServlet("/adminProject")
public class AdminProjectServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("adminId") == null) {
            resp.sendRedirect("adminLogin.jsp");
            return;
        }
        int id = Integer.parseInt(req.getParameter("id"));
        String action = req.getParameter("action");
        String comment = req.getParameter("comments");

        ProjectDao dao = new ProjectDao();
        Project p = dao.findById(id);
        if (p != null) {
            if ("approve".equals(action)) p.setStatus("A");
            else if ("reject".equals(action)) p.setStatus("D");
            if (comment != null && !comment.trim().isEmpty()) p.setComments(comment);
            dao.update(p);
        }
        resp.sendRedirect("adminHome?msg=updated");
    }
}
