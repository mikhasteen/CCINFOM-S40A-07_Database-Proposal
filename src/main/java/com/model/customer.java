package com.model;

import java.sql.*;

public class Customer{
    //attributes 
    private int customer_id;
    private String first_name;
    private String middle_name;
    private String last_name;
    private String phone_number;
    private String email;
    private String passport_number;
    private String nationality;
    private Date birthday;
    private String membership_status;

    //getters 
    public int getcustomer_id(){
        return customer_id;
    }

    public String getfirst_name(){
        return first_name;
    }

    public String getmiddle_name(){
        return middle_name;
    }

    public String getlast_name(){
        return last_name;
    }

    public String getphone_number(){
        return phone_number;
    }

    public String getemail(){
        return email;
    }

    public String getpassport_number(){
        return passport_number;
    }

    public String getnationality(){
        return nationality;
    }

    public Date getbirthday(){
        return birthday;
    }

    public String getmembership_status(){
        return membership_status;
    }

    //setters
    public void setcustomer_id(int customer_id){
        this.customer_id = customer_id;
    }

    public void setfirst_name(String first_name){
        this.first_name = first_name;
    }

    public void setmiddle_name(String middle_name){
        this.middle_name = middle_name;
    }

    public void setlast_name(String last_name){
        this.last_name = last_name;
    }

    public void setphone_number(String phone_number){
        this.phone_number = phone_number;
    }

    public void setemail(String email){
        this.email = email;
    }

    public void setpassport_number(String passport_number){
        this.passport_number = passport_number;
    }

    public void setnationality(String nationality){
        this.nationality = nationality;
    }

    public void setbirthday(Date birthday){
        this.birthday = birthday;
    }

    public void setmembership_status(String membership_status){
        this.membership_status = membership_status;
    }
}