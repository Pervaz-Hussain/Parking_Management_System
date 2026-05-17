package com.parking.dao;

import java.sql.Connection;

import java.util.ArrayList;
import java.util.List;

import com.parking.model.BookingDetails;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.parking.model.Booking;
import com.parking.util.DBConnection;

import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    // 🔹 Save booking into DB
    public boolean saveBooking(Booking booking) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO bookings (user_id, vehicle_type, vehicle_number, no_of_days, amount) VALUES (?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, booking.getUserId());
            ps.setString(2, booking.getVehicleType());
            ps.setString(3, booking.getVehicleNumber());
            ps.setInt(4, booking.getNoOfDays());
            ps.setDouble(5, booking.getAmount());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // 🔹 Count total bookings (for slot check)
    public int getTotalBookings() {
        int count = 0;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT COUNT(*) FROM bookings";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }
    
    public List<Booking> getBookingsByUser(int userId) {

        List<Booking> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM bookings WHERE user_id = ? ORDER BY id DESC";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Booking b = new Booking();

                b.setId(rs.getInt("id"));
                b.setUserId(rs.getInt("user_id"));
                b.setVehicleType(rs.getString("vehicle_type"));
                b.setVehicleNumber(rs.getString("vehicle_number"));
                b.setNoOfDays(rs.getInt("no_of_days"));
                b.setAmount(rs.getDouble("amount"));

                list.add(b);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    
    public List<BookingDetails> getAllBookings() {

        List<BookingDetails> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql =
                "SELECT b.id, u.name, u.email, " +
                "b.vehicle_type, b.vehicle_number, " +
                "b.no_of_days, b.amount, b.booking_date " +
                "FROM bookings b " +
                "JOIN users u " +
                "ON b.user_id = u.id " +
                "ORDER BY b.id DESC";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                BookingDetails bd = new BookingDetails();

                bd.setBookingId(rs.getInt("id"));
                bd.setUserName(rs.getString("name"));
                bd.setEmail(rs.getString("email"));
                bd.setVehicleType(rs.getString("vehicle_type"));
                bd.setVehicleNumber(rs.getString("vehicle_number"));
                bd.setNoOfDays(rs.getInt("no_of_days"));
                bd.setAmount(rs.getDouble("amount"));
                bd.setBookingDate(rs.getString("booking_date"));

                list.add(bd);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}