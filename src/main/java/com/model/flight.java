package com.model;

import java.util.*;
import java.io.*;
import java.sql.*;

public class Flight {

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

    final String DEFAULT_STATUS = "Scheduled";
    final int DEFAULT_CAPACITY = 100;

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

    private static Properties props = new Properties();

    static
    {
        try(InputStream input = Flight.class.getClassLoader().getResourceAsStream("db.properties"))
        {
            if(input == null)
                throw new IOException("Database Connection: Not Found (url, username, password)");

            props.load(input);

        } catch (IOException e)
        {
            e.printStackTrace();
        }
    }

    public int record_flight()
    {
        try
        {
            Class.forName("com.mysql.cj.jdbc.Driver");

            //Connect to database
            Connection conn;
            conn = DriverManager.getConnection(
                props.getProperty("db.url"),        //url
                props.getProperty("db.username"),   //root
                props.getProperty("db.password")    //password
            );
            System.out.println("Connection Succesful");

            //Prepare SQL Statement
            PreparedStatement pstmt = conn.prepareStatement
                ("INSERT INTO FLIGHT (flight_code, airline_code, origin, destination, departure, arrival, base_fare) VALUES (?, ?, ?, ?, ?, ?, ?)");
            pstmt.setString(1, flight_code);
            pstmt.setString(2, flight_code.substring(0, 2));
            pstmt.setString(3, origin);
            pstmt.setString(4, destination);
            pstmt.setString(5, departure);
            pstmt.setString(6, arrival);
            pstmt.setDouble(7, base_fare);

            pstmt.executeUpdate();

            flight_codeList.add(flight_code);
            airline_codeList.add(airline_code);
            originList.add(origin);
            destinationList.add(destination);
            departureList.add(departure);
            arrivalList.add(arrival);
            base_fareList.add(base_fare);

            statusList.add(DEFAULT_STATUS);
            capacityList.add(DEFAULT_CAPACITY);


            pstmt.close();
            conn.close();

            return 1;

        } catch (Exception e)
        {
            System.out.println(e.getMessage());
            return 0;
        }
    }

    public int update_flight()
    {
        try
        {
            Class.forName("com.mysql.cj.jdbc.Driver");

            //Connect to database
            Connection conn;
            conn = DriverManager.getConnection(
                props.getProperty("db.url"),        //url
                props.getProperty("db.username"),   //root
                props.getProperty("db.password")    //password
            );
            System.out.println("Connection Succesful");

            //Prepare SQL Statement
            PreparedStatement pstmt = conn.prepareStatement
                ("UPDATE FLIGHT SET arrival = ?, status = ? WHERE flight_code = ?");
            pstmt.setString(1, arrival);
            pstmt.setString(2, status);
            pstmt.setString(3, flight_code);

            pstmt.executeUpdate();

            pstmt.close();
            conn.close();

            return 1;

        } catch (Exception e)
        {
            e.printStackTrace();
            return 0;
        }
    }

    public int delete_flight()
    {
        try
        {
            Class.forName("com.mysql.cj.jdbc.Driver");

            //Connect to database
            Connection conn;
            conn = DriverManager.getConnection(
                props.getProperty("db.url"),        //url
                props.getProperty("db.username"),   //root
                props.getProperty("db.password")    //password
            );
            System.out.println("Connection Succesful");

            //Prepare SQL Statement
            PreparedStatement pstmt = conn.prepareStatement
                ("DELETE FROM FLIGHT WHERE flight_code = ?");
            pstmt.setString(1, flight_code);
            
            pstmt.executeUpdate();

            pstmt.close();
            conn.close();

            return 1;

        } catch (Exception e)
        {
            e.printStackTrace();
            return 0;
        }
    }


    public static void main(String[] args)
    {
        Flight F = new Flight();

        //Test recording
        F.flight_code = "PR-1234";
        F.origin = "MNL";
        F.destination = "CEB";
        F.departure = "2025/12/12 10:00:00";
        F.arrival = "2025/12/12 11:00:00";
        F.base_fare = 2300.00;

        F.record_flight();

        // //Test updating
        // F.flight_code = "PR-1234";
        // F.arrival = "2025/12/12 12:00:00";
        // F.status = "Delayed";

        // F.update_flight();

        // //Test deleting
        // F.flight_code = "PR-1234";
       
        // F.delete_flight();
    }
}