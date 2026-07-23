package com.example.hotel.servlet;

import com.example.hotel.model.Booking;
import com.example.hotel.model.Room;
import com.example.hotel.service.HotelService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/")
public class HotelServlet extends HttpServlet {
    private final HotelService hotelService = new HotelService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        populateRequest(request);
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String message = null;

        if ("bookRoom".equals(action)) {
            try {
                int roomId = Integer.parseInt(request.getParameter("roomId"));
                String guestName = request.getParameter("guestName");
                String checkIn = request.getParameter("checkIn");
                String checkOut = request.getParameter("checkOut");
                message = hotelService.createBooking(roomId, guestName, checkIn, checkOut);
            } catch (NumberFormatException e) {
                message = "Invalid room selection.";
            }
        }

        request.setAttribute("message", message);
        populateRequest(request);
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }

    private void populateRequest(HttpServletRequest request) {
        List<Room> rooms = hotelService.findRooms();
        List<Booking> bookings = hotelService.findBookings();
        request.setAttribute("rooms", rooms);
        request.setAttribute("bookings", bookings);
    }
}
