package com.parking.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.parking.dao.BookingDAO;
import com.parking.model.BookingDetails;
import com.parking.model.User;

@WebServlet("/adminBookings")
public class AdminBookingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // 🔹 Get session
        HttpSession session = req.getSession();

        User user = (User) session.getAttribute("user");

        // 🔹 Security check
        if (user == null || !user.getRole().equalsIgnoreCase("admin")) {

            res.sendRedirect("login.jsp");
            return;
        }

        // 🔹 DAO call
        BookingDAO dao = new BookingDAO();

        List<BookingDetails> bookingList = dao.getAllBookings();

        // 🔹 Send data to JSP
        req.setAttribute("bookingList", bookingList);

        // 🔹 Open admin page
        req.getRequestDispatcher("adminBookings.jsp").forward(req, res);
    }
}