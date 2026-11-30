package com.model;

public class BookedFlightRow {
    
    //Attributes
    public String airline_code;
    public String airline_name;
    public int total_booked_flights;

    //Getters
    public String getairline_code()
    {
        return airline_code;
    }

    public String getairline_name()
    {
        return airline_name;
    }

    public int gettotal_booked_flights()
    {
        return total_booked_flights;
    }

    //Setters
    public void setairline_code(String airline_code)
    {
        this.airline_code = airline_code;
    }

    public void setairline_name(String airline_name)
    {
        this.airline_name = airline_name;
    }

    public void settotal_booked_flights(int total_booked_flights)
    {
        this.total_booked_flights = total_booked_flights;
    }
}
