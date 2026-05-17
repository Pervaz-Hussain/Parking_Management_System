package com.parking.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.parking.dao.UserDAO;
import com.parking.model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.login(email, password);

        if (user != null) {

            HttpSession session = req.getSession();
            session.setAttribute("user", user);

            if (user.getRole().equals("admin")) {
            	req.getRequestDispatcher("/adminDashboard.jsp").forward(req, res);
            } else {
            	req.getRequestDispatcher("/userDashboard.jsp").forward(req, res);
            }

        } else {
            res.getWriter().println("Invalid credentials ❌");
        }
    }
}