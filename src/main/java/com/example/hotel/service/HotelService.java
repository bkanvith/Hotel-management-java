package com.example.hotel.service;

import com.example.hotel.model.Booking;
import com.example.hotel.model.Room;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.atomic.AtomicInteger;

public class HotelService {
    private final List<Room> rooms = new ArrayList<>();
    private final List<Booking> bookings = new ArrayList<>();
    private final AtomicInteger roomIdGenerator = new AtomicInteger(1);
    private final AtomicInteger bookingIdGenerator = new AtomicInteger(1);

    public HotelService() {
        rooms.add(new Room(roomIdGenerator.getAndIncrement(), "Deluxe Room", "Spacious room with modern amenities and city view.", 3499.0, "images/deluxe.jpg", "Available"));
        rooms.add(new Room(roomIdGenerator.getAndIncrement(), "Executive Room", "Elegant room with premium facilities and extra comfort.", 4999.0, "images/executive.jpg", "Available"));
        rooms.add(new Room(roomIdGenerator.getAndIncrement(), "Suite Room", "Luxury suite with separate living area and exclusive services.", 7999.0, "images/suite.jpg", "Available"));
    }

    public List<Room> findRooms() {
        return Collections.unmodifiableList(rooms);
    }

    public List<Booking> findBookings() {
        return Collections.unmodifiableList(bookings);
    }

    public String createBooking(int roomId, String guestName, String checkIn, String checkOut) {
        Optional<Room> roomOptional = rooms.stream().filter(room -> room.getId() == roomId).findFirst();
        if (roomOptional.isEmpty()) {
            return "Room not found.";
        }

        Room room = roomOptional.get();
        if (!"Available".equalsIgnoreCase(room.getStatus())) {
            return "Room is not available.";
        }

        room.setStatus("Booked");
        bookings.add(new Booking(bookingIdGenerator.getAndIncrement(), roomId, guestName, checkIn, checkOut));
        return "Booking created successfully.";
    }
}
