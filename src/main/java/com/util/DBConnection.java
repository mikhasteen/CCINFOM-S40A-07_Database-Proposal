package com.util;

import java.io.*;
import java.sql.*;
import java.util.Properties;

public class DBConnection{

    private static Properties props = new Properties();

    static
    {
        try
        {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e)
        {
            throw new ExceptionInInitializerError(e);
        }

        try(InputStream input = DBConnection.class.getClassLoader().getResourceAsStream("db.properties")){
            if(input == null){
                throw new IOException("Database Connection: Not Found (url, username, password)");
            }
            props.load(input);
        } catch (IOException e){
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws SQLException{

        // try
        // {
        //     //Connect to database
        //     Connection conn;
        //     conn = DriverManager.getConnection(
        //         props.getProperty("db.url"),        //url
        //         props.getProperty("db.username"),   //root
        //         props.getProperty("db.password")    //password
        //     );
        //     System.out.println("Connection Succesful");
        //     conn.close();
        // } catch (Exception e)
        // {
        //     System.out.println(e.getMessage());
        //     return 0;
        // }

        return DriverManager.getConnection(
            props.getProperty("db.url"),        //url
            props.getProperty("db.username"),   //root
            props.getProperty("db.password")    //password
            );
    }
    
}