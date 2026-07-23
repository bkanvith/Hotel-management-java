package com.example.hotel.model;

public class Booking {
    private final int id;
    private final int roomId;
    private final String guestName;
    private final String checkIn;
    private final String checkOut;

    public Booking(int id, int roomId, String guestName, String checkIn, String checkOut) {
        this.id = id;
        this.roomId = roomId;
        this.guestName = guestName;
        this.checkIn = checkIn;
        this.checkOut = checkOut;
    }

    public int getId() {
        return id;
    }

    public int getRoomId() {
        return roomId;
    }

    public String getGuestName() {
        return guestName;
    }

    public String getCheckIn() {
        return checkIn;
    }

    public String getCheckOut() {
        return checkOut;
    }
}
