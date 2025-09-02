package com.pms.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.pms.dao.AdminDao;
import com.pms.entity.Admin;

@WebServlet("/adminLogin")
public class AdminLogin extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        Admin a = new AdminDao().findByUsernameAndPassword(username, password);
        if (a != null) {
            HttpSession session = req.getSession();
            session.setAttribute("adminId", a.getId());
            session.setAttribute("adminName", a.getName());
            resp.sendRedirect("adminHome");
        } else {
            resp.sendRedirect("adminLogin.jsp?err=1");
        }
    }
}
