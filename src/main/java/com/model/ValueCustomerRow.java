package com.model;

import java.math.BigDecimal;

public class ValueCustomerRow{
    private String airline_code;
    private String airline_name;
    private int customer_id;
    private String customer_name;
    private String membership_status;
    private int total_bookings;
    private BigDecimal total_spent;
    private int rank;

    //getters 
    public String getairline_code(){
        return airline_code;
    }

    public String getairline_name(){
        return airline_name;
    }

    public int getcustomer_id(){
        return customer_id;
    }

    public String getcustomer_name(){
        return customer_name;
    }

    public String getmembership_status(){
        return membership_status;
    }

    public int gettotal_bookings(){
        return total_bookings;
    }

    public BigDecimal gettotal_spent(){
        return total_spent;
    }

    public int getrank(){
        return rank;
    }

    //setters
    public void setairline_code(String airline_code){
        this.airline_code = airline_code;
    }

    public void setairline_name(String airline_name){
        this.airline_name = airline_name;
    }

    public void setcustomer_id(int customer_id){
        this.customer_id = customer_id;
    }

    public void setcustomer_name(String customer_name){
        this.customer_name = customer_name;
    }

    public void setmembership_status(String membership_status){
        this.membership_status = membership_status;
    }

    public void settotal_bookings(int total_bookings){
        this.total_bookings = total_bookings;
    }

    public void settotal_spent(BigDecimal total_spent){
        this.total_spent = total_spent;
    }

    public void setrank(int rank){
        this.rank = rank;
    }
}