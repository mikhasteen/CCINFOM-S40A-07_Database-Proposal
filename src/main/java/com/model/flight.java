package com.model;

import java.util.*;
import java.sql.*;

public class flight {

    //Fields
    public String flight_code;
    public String airline_code;
    public String origin;
    public String destination;
    public String departure;
    public String arrival;
    public double base_fare;
    public String status;
    public int capacity;

    //Lists
    public ArrayList<String> flight_codeList = new ArrayList<>();
    public ArrayList<String> airline_codeList = new ArrayList<>();
    public ArrayList<String> originList = new ArrayList<>();
    public ArrayList<String> destinationList = new ArrayList<>();
    public ArrayList<String> departureList = new ArrayList<>();
    public ArrayList<String> arrivalList = new ArrayList<>();
    public ArrayList<Double> base_fareList = new ArrayList<>();
    public ArrayList<String> statusList = new ArrayList<>();
    public ArrayList<Integer> capacityList = new ArrayList<>();

    // public flight(String flight_code, String origin, String destination, String departure, String arrival, double base_fare)
    // {

    // }

    public int record_flight()
    {
        // try
        // {
        //     //Connect to database
        //     Connection con;
        //     conn = DriveManager.getConnection("jdbc:mysql://localhost:3306/");
        //         //url
        //         //root
        //         //password

        //     return 1;

        // } catch (Exception e)
        // {
        //     System.out.println(e.getMessage());
        //     return 0;
        // }
    }
    
}
