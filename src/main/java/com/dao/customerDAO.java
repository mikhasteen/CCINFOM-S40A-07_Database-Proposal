package com.dao;

import com.model.Customer;
import com.util.DBConnection;

import java.sql.*;
import java.util.*;

public class CustomerDAO{

    //add customer records 
    public int addCustomer(Customer c) throws SQLException{
        //prepare SQL statements 
       String sql = "INSERT INTO customer "
                    + "(first_name, middle_name, last_name, phone_number, email, "
                    + "passport_number, nationality, birthday, membership_status)"
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)){
                pstmt.setString(1, c.getfirst_name());
                pstmt.setString(2, c.getmiddle_name());         //double check
                pstmt.setString(3, c.getlast_name());
                pstmt.setString(4, c.getphone_number());
                pstmt.setString(5, c.getemail());
                pstmt.setString(6, c.getpassport_number());
                pstmt.setString(7, c.getnationality());
                pstmt.setDate(8, c.getbirthday());
                pstmt.setString(9, c.getmembership_status());

                pstmt.executeUpdate();

                try(ResultSet rs = pstmt.getGeneratedKeys()){
                    if(rs.next()){
                        return rs.getInt(1);
                    }
                    else{
                        return -1;
                    }
                }
            }
    }
        
    //returns the customer with this id, if it doesn't exist
    public Customer getCustomerById(int customer_id) throws SQLException{
        String sql = "SELECT * FROM customer WHERE customer_id = ?";
        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)){
                pstmt.setInt(1, customer_id);
                try(ResultSet rs = pstmt.executeQuery()){
                    if (rs.next()){
                        return mapRow(rs);
                    }
                    else{
                        return null;
                    }
                }
        }
    }

    //update data
    public boolean updateCustomer(Customer c) throws SQLException{
        String sql =    "UPDATE customer SET phone_number = ?, email = ?, membership_status = ?"
                        + "WHERE customer_id = ?";
        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)){  
                pstmt.setString(1, c.getphone_number());
                pstmt.setString(2, c.getemail());
                pstmt.setString(3, c.getmembership_status());
                pstmt.setInt(4, c.getcustomer_id());

                return pstmt.executeUpdate() > 0;
        }
    }

    //delete customer
    public boolean deleteCustomer(int customer_id) throws SQLException{
        String sql = "DELETE FROM customer WHERE customer_id = ?";
        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)){
                pstmt.setInt(1, customer_id);
                return pstmt.executeUpdate() > 0;
            }
        
    }

    //display all customers 
    public List<Customer> getAllCustomers() throws SQLException{
        List<Customer> list = new ArrayList<>();
        String sql = "SELECT * FROM customer ORDER BY customer_id";

        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql);
                ResultSet rs = pstmt.executeQuery()){
                    while(rs.next()){
                        list.add(mapRow(rs));
                    }
            }
        return list;
    }

    //view data 
    public List<Customer> getCustomerByMembershipStatus(String membership_status) throws SQLException{
        List<Customer> list = new ArrayList<>();
        String sql = "SELECT * FROM customer WHERE membership_status = ? ORDER BY customer_id";
        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)){
                pstmt.setString(1, membership_status);
                try(ResultSet rs = pstmt.executeQuery()){
                    while(rs.next()){
                        list.add(mapRow(rs));
                    }
                }
            }
        return list;
    }

    private Customer mapRow(ResultSet rs) throws SQLException{
        Customer c = new Customer();
        c.setcustomer_id(rs.getInt("customer_id"));
        c.setfirst_name(rs.getString("first_name"));
        c.setmiddle_name(rs.getString("middle_name"));
        c.setlast_name(rs.getString("last_name"));
        c.setphone_number(rs.getString("phone_number"));
        c.setemail(rs.getString("email"));
        c.setpassport_number(rs.getString("passport_number"));
        c.setnationality(rs.getString("nationality"));
        c.setbirthday(rs.getDate("birthday"));
        c.setmembership_status(rs.getString("membership_status"));
            return c;
    }
}