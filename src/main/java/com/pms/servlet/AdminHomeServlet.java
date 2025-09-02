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

@WebServlet("/adminHome")
public class AdminHomeServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("adminId") == null) {
            resp.sendRedirect("adminLogin.jsp");
            return;
        }
        List<Project> list = new ProjectDao().findAll();
        req.setAttribute("allProjects", list);
        req.getRequestDispatcher("adminHome.jsp").forward(req, resp);
    }
}

