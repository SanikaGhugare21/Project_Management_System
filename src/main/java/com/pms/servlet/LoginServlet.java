package com.pms.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.pms.dao.UserDao;
import com.pms.entity.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        User u = new UserDao().findByEmailAndPassword(email, password);
        if (u != null) {
            HttpSession session = req.getSession();
            session.setAttribute("userId", u.getId());
            session.setAttribute("userName", u.getName());
            resp.sendRedirect("userHome");
        } else {
            resp.sendRedirect("login.jsp?err=1");
        }
    }
}

