package com.pms.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.pms.dao.UserDao;
import com.pms.entity.User;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        User u = new User();
        u.setName(req.getParameter("name"));
        u.setEmail(req.getParameter("email"));
        u.setDob(req.getParameter("dob"));
        u.setLocation(req.getParameter("location"));
        u.setGender(req.getParameter("gender"));
        u.setMobile(req.getParameter("mobile"));
        u.setPassword(req.getParameter("password"));

        new UserDao().save(u);
        resp.sendRedirect("login.jsp?msg=registered");
    }
}

