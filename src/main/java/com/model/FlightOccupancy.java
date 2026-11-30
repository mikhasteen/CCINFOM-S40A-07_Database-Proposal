package com.model;

// One row of the Flight Occupancy Report.
//  - A flight row has flight_code and departure filled in.
//  - A route summary row leaves flight_code and departure null and fills in flight_count.
public class FlightOccupancy {

    // attributes
    private String origin;
    private String destination;
    private String flight_code;
    private String departure;
    private int capacity;        // total seat capacity
    private int booked_seats;    // Confirmed reservations
    private double occupancy;    // percentage of booked seats, 0 to 100
    private int flight_count;    // route rows only: how many flights the route had in the month

    // getters
    public String getorigin() {
        return origin;
    }

    public String getdestination() {
        return destination;
    }

    public String getflight_code() {
        return flight_code;
    }

    public String getdeparture() {
        return departure;
    }

    public int getcapacity() {
        return capacity;
    }

    public int getbooked_seats() {
        return booked_seats;
    }

    public double getoccupancy() {
        return occupancy;
    }

    public int getflight_count() {
        return flight_count;
    }

    // setters
    public void setorigin(String origin) {
        this.origin = origin;
    }

    public void setdestination(String destination) {
        this.destination = destination;
    }

    public void setflight_code(String flight_code) {
        this.flight_code = flight_code;
    }

    public void setdeparture(String departure) {
        this.departure = departure;
    }

    public void setcapacity(int capacity) {
        this.capacity = capacity;
    }

    public void setbooked_seats(int booked_seats) {
        this.booked_seats = booked_seats;
    }

    public void setoccupancy(double occupancy) {
        this.occupancy = occupancy;
    }

    public void setflight_count(int flight_count) {
        this.flight_count = flight_count;
    }
}