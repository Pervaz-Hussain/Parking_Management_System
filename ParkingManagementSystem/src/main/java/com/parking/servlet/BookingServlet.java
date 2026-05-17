package com.parking.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.parking.dao.BookingDAO;
import com.parking.model.Booking;
import com.parking.model.User;
import com.parking.util.PriceCalculator;

@WebServlet("/book")
public class BookingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // 🔹 Get session user
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        // 🔹 Get form data
        String vehicleType = req.getParameter("vehicleType");
        String vehicleNumber = req.getParameter("vehicleNumber");

        int noOfDays = 0;
        try {
            noOfDays = Integer.parseInt(req.getParameter("noOfDays"));
        } catch (Exception e) {
            req.setAttribute("message", "Invalid number of days");
            req.getRequestDispatcher("booking.jsp").forward(req, res);
            return;
        }

        if (vehicleType == null || vehicleType.isEmpty()) {
            req.setAttribute("message", "Please select vehicle type");
            req.getRequestDispatcher("booking.jsp").forward(req, res);
            return;
        }

        // 🔹 Slot check
        BookingDAO dao = new BookingDAO();
        int totalBookings = dao.getTotalBookings();
        int MAX_SLOTS = 30;

        if (totalBookings >= MAX_SLOTS) {
            req.setAttribute("message", "No parking slots available ❌");
            req.getRequestDispatcher("booking.jsp").forward(req, res);
            return;
        }

        // 🔹 Calculate amount
        double amount = PriceCalculator.calculateAmount(vehicleType, noOfDays);

        // 🔹 Create booking
        Booking booking = new Booking();
        booking.setUserId(user.getId());
        booking.setVehicleType(vehicleType);
        booking.setVehicleNumber(vehicleNumber);
        booking.setNoOfDays(noOfDays);
        booking.setAmount(amount);

        // 🔹 Save
        boolean status = dao.saveBooking(booking);

        if (status) {
            req.setAttribute("amount", amount);
            req.getRequestDispatcher("bookingSuccess.jsp").forward(req, res);
        } else {
            req.setAttribute("message", "Booking failed. Try again.");
            req.getRequestDispatcher("booking.jsp").forward(req, res);
        }
        
        System.out.println("BookingServlet HIT");
    }
}