package com.pms.servlet;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.pms.dao.ProjectDao;
import com.pms.entity.Project;

@WebServlet("/userHome")
public class UserHomeServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        int uid = (int) session.getAttribute("userId");
        List<Project> myProjects = new ProjectDao().findByUserId(uid);
        req.setAttribute("projects", myProjects);
        req.getRequestDispatcher("userHome.jsp").forward(req, resp);
    }
}
