// IGNORE THIS!!! ITS JS FOR TESTING

// package com.util;

// import java.sql.*;

// public class ConnectionTest{
//     public static void main(String[] args){
//         try(Connection conn = DBConnection.getConnection();
//             Statement st = conn.createStatement();
//             ResultSet rs = st.executeQuery("SELECT DATABASE()")){

//                 System.out.println("Connected");
//                 if(rs.next()){
//                     System.out.println("Using db: " + rs.getString(1));
//                 }
//             }catch (Exception e){
//                 System.out.println("Connection Failed " +e);
//                 e.printStackTrace();
//             }
//     }
// }