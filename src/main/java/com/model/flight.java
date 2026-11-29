package com.model;

import java.sql.*;

public class Flight {

    //Attributes
    public String flight_code;
    public String airline_code;
    public String origin;
    public String destination;
    public String departure;
    public String arrival;
    public double base_fare;
    public String status;
    public int capacity;

    final String DEFAULT_STATUS = "Scheduled";
    final int DEFAULT_CAPACITY = 100;

    //Getters
    public String getflight_code()
    {
        return flight_code;
    }

    public String getairline_code()
    {
        return airline_code;
    }

    public String getorigin()
    {
        return origin;
    }

    public String getdestination()
    {
        return destination;
    }

    public String getdeparture()
    {
        return departure;
    }

    public String getarrival()
    {
        return arrival;
    }

    public double getbase_fare()
    {
        return base_fare;
    }

    public String getstatus()
    {
        return status;
    }

    public int getcapacity()
    {
        return capacity;
    }

    //Setters
    public void setflight_code(String flight_code)
    {
        this.flight_code = flight_code;
    }

    public void setairline_code(String airline_code)
    {
        this.airline_code = airline_code;
    }

    public void setorigin(String origin)
    {
        this.origin = origin;
    }

    public void setdestination(String destination)
    {
        this.destination = destination;
    }

    public void setdeparture(String departure)
    {
        this.departure = departure;
    }

    public void setarrival(String arrival)
    {
        this.arrival = arrival;
    }

    public void setbase_fare(double base_fare)
    {
        this.base_fare = base_fare;
    }

    public void setstatus(String status)
    {
        this.status = status;
    }

    public void setcapacity(int capacity)
    {
        this.capacity = capacity;
    }
}
