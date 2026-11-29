package com.model;

public class Reservation {

    // attributes (match the RESERVATION table)
    private int booking_number;
    private int customer_id;
    private String flight_code;
    private String booking_date;
    private String seat_code;
    private String travel_class;
    private double cost;
    private String payment_status;
    private String booking_status;

    // getters
    public int getbooking_number() {
        return booking_number;
    }

    public int getcustomer_id() {
        return customer_id;
    }

    public String getflight_code() {
        return flight_code;
    }

    public String getbooking_date() {
        return booking_date;
    }

    public String getseat_code() {
        return seat_code;
    }

    public String gettravel_class() {
        return travel_class;
    }

    public double getcost() {
        return cost;
    }

    public String getpayment_status() {
        return payment_status;
    }

    public String getbooking_status() {
        return booking_status;
    }

    // setters
    public void setbooking_number(int booking_number) {
        this.booking_number = booking_number;
    }

    public void setcustomer_id(int customer_id) {
        this.customer_id = customer_id;
    }

    public void setflight_code(String flight_code) {
        this.flight_code = flight_code;
    }

    public void setbooking_date(String booking_date) {
        this.booking_date = booking_date;
    }

    public void setseat_code(String seat_code) {
        this.seat_code = seat_code;
    }

    public void settravel_class(String travel_class) {
        this.travel_class = travel_class;
    }

    public void setcost(double cost) {
        this.cost = cost;
    }

    public void setpayment_status(String payment_status) {
        this.payment_status = payment_status;
    }

    public void setbooking_status(String booking_status) {
        this.booking_status = booking_status;
    }
}
