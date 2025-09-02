package com.pms.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.pms.dao.ProjectDao;
import com.pms.dao.UserDao;
import com.pms.entity.Project;
import com.pms.entity.User;

@WebServlet("/project")
public class ProjectServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        String action = req.getParameter("action");
        ProjectDao dao = new ProjectDao();

        if ("add".equals(action)) {
            int uid = (int) session.getAttribute("userId");
            User user = new UserDao().findById(uid);

            Project p = new Project();
            p.setName(req.getParameter("name"));
            p.setDescription(req.getParameter("description"));
            p.setCategory(req.getParameter("category"));
            p.setUser(user);
            p.setStatus("P");
            dao.save(p);
            resp.sendRedirect("userHome?msg=added");
        } else if ("update".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            Project p = dao.findById(id);
            if (p != null) {
                p.setName(req.getParameter("name"));
                p.setDescription(req.getParameter("description"));
                p.setCategory(req.getParameter("category"));
                // keep status/comments as is
                dao.update(p);
            }
            resp.sendRedirect("userHome?msg=updated");
        }
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // delete via GET with id param (simple for demo)
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        String action = req.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            new ProjectDao().delete(id);
            resp.sendRedirect("userHome?msg=deleted");
        }
    }
}
