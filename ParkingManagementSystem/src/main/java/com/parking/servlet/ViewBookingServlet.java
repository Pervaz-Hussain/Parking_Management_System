package com.parking.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.parking.dao.BookingDAO;
import com.parking.model.Booking;
import com.parking.model.User;

@WebServlet("/viewBookings")
public class ViewBookingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // 🔹 1. Get logged-in user
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        // 🔹 2. Call DAO
        BookingDAO dao = new BookingDAO();
        List<Booking> bookings = dao.getBookingsByUser(user.getId());

        // 🔹 3. Send data to JSP
        req.setAttribute("bookingList", bookings);

        // 🔹 4. Forward to JSP
        req.getRequestDispatcher("viewBookings.jsp").forward(req, res);
    }
}