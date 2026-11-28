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

    public int read_flight()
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
                ("SELECT * FROM FLIGHT");

            ResultSet rs = pstmt.executeQuery();

            while(rs.next())
            {
                flight_codeList.add(rs.getString("flight_code"));
                airline_codeList.add(rs.getString("airline_code"));
                originList.add(rs.getString("origin"));
                destinationList.add(rs.getString("destination"));
                departureList.add(rs.getString("departure"));
                arrivalList.add(rs.getString("arrival"));
                base_fareList.add(rs.getDouble("base_fare"));
                statusList.add(rs.getString("status"));
                capacityList.add(rs.getInt("capacity"));
            }

            rs.close();
            pstmt.close();
            conn.close();

            return 1;

        } catch (Exception e)
        {
            System.out.println(e.getMessage());
            return 0;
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
            airline_codeList.add(flight_code.substring(0, 2));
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

            //Update the Array List
            int index = -1;
            for(int i=0; i<flight_codeList.size() && index==-1; i++)
            {
                if(flight_codeList.get(i).equals(flight_code))
                    index = i;
            }

            if(index != -1)
            {
                arrivalList.set(index, arrival);
                statusList.set(index, status);
            }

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

            int index = flight_codeList.indexOf(flight_code);
            if(index != -1)
            {
                flight_codeList.remove(index);
                airline_codeList.remove(index);
                originList.remove(index);
                destinationList.remove(index);
                departureList.remove(index);
                arrivalList.remove(index);
                base_fareList.remove(index);
                statusList.remove(index);
                capacityList.remove(index);
            }

            pstmt.close();
            conn.close();

            return 1;

        } catch (Exception e)
        {
            e.printStackTrace();
            return 0;
        }
    }

    public int view_flight(String status)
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

            //Clear Array Lists to store filtered records
            flight_codeList.clear();
            airline_codeList.clear();
            originList.clear();
            destinationList.clear();
            departureList.clear();
            arrivalList.clear();
            base_fareList.clear();
            statusList.clear();
            capacityList.clear();

            String sqlstmt;

            if(!status.equals("All Status"))
            {
                sqlstmt = "SELECT * FROM FLIGHT WHERE status = ?";
            } else
            {
                sqlstmt = "SELECT * FROM FLIGHT";
            }

            //Prepare SQL Statement
            PreparedStatement pstmt = conn.prepareStatement
                (sqlstmt);
            
            if(!status.equals("All Status"))
                pstmt.setString(1, status);

            ResultSet rs = pstmt.executeQuery();

            while(rs.next())
            {
                flight_codeList.add(rs.getString("flight_code"));
                airline_codeList.add(rs.getString("airline_code"));
                originList.add(rs.getString("origin"));
                destinationList.add(rs.getString("destination"));
                departureList.add(rs.getString("departure"));
                arrivalList.add(rs.getString("arrival"));
                base_fareList.add(rs.getDouble("base_fare"));
                statusList.add(rs.getString("status"));
                capacityList.add(rs.getInt("capacity"));
            }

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
        //Flight F = new Flight();

        // //Test recording
        // F.flight_code = "PR-1234";
        // F.origin = "MNL";
        // F.destination = "CEB";
        // F.departure = "2025/12/12 10:00:00";
        // F.arrival = "2025/12/12 11:00:00";
        // F.base_fare = 2300.00;

        // F.record_flight();

        // //Test updating
        // F.flight_code = "PR-1234";
        // F.arrival = "2025/12/12 12:00:00";
        // F.status = "Delayed";

        // F.update_flight();

        // //Test deleting
        // F.flight_code = "PR-1234";
       
        // F.delete_flight();

        //Test viewing
        // String status = "Delayed";
        // F.view_flight(status);
        
        // for(int i=0; i<F.flight_codeList.size(); i++)
        // {
        //     System.out.printf("%s", F.flight_codeList.get(i));
        // }
    }
}