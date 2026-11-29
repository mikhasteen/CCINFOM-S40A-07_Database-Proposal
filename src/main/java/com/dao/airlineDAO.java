// package com.dao;

// import com.model.Airline;
// import com.util.DBConnection;

// import java.sql.Connection;
// import java.sql.PreparedStatement;
// import java.sql.ResultSet;
// import java.sql.SQLException;
// import java.sql.Types;
// import java.util.ArrayList;
// import java.util.List;

// public class AirlineDAO {

//     public int addAirline(Airline airline) throws SQLException {
//         String sql = "INSERT INTO AIRLINE "
//                    + "(airline_code, airline_name, continent, contact_no, support_email, fleet_size, status) "
//                    + "VALUES (?, ?, ?, ?, ?, ?, ?)";
//         try (Connection conn = DBConnection.getConnection();
//              PreparedStatement pstmt = conn.prepareStatement(sql)) {
//             pstmt.setString(1, airline.getAirlineCode());
//             pstmt.setString(2, airline.getAirlineName());
//             pstmt.setString(3, airline.getContinent());
//             pstmt.setString(4, airline.getContactNo());
//             pstmt.setString(5, airline.getSupportEmail());
//             if (airline.getFleetSize() == null) {
//                 pstmt.setNull(6, Types.INTEGER);
//             } else {
//                 pstmt.setInt(6, airline.getFleetSize());
//             }
//             pstmt.setString(7, airline.getStatus());

//             return pstmt.executeUpdate();
//         }
//     }

//     public Airline getAirlineByCode(String airlineCode) throws SQLException {
//         String sql = "SELECT * FROM AIRLINE WHERE airline_code = ?";
//         try (Connection conn = DBConnection.getConnection();
//              PreparedStatement pstmt = conn.prepareStatement(sql)) {
//             pstmt.setString(1, airlineCode);
//             try (ResultSet rs = pstmt.executeQuery()) {
//                 if (rs.next()) {
//                     return mapRow(rs);
//                 }
//                 return null;
//             }
//         }
//     }

//     public boolean updateAirline(Airline airline) throws SQLException {
//         String sql = "UPDATE AIRLINE SET airline_name = ?, continent = ?, contact_no = ?, "
//                    + "support_email = ?, fleet_size = ?, status = ? "
//                    + "WHERE airline_code = ?";
//         try (Connection conn = DBConnection.getConnection();
//              PreparedStatement pstmt = conn.prepareStatement(sql)) {
//             pstmt.setString(1, airline.getAirlineName());
//             pstmt.setString(2, airline.getContinent());
//             pstmt.setString(3, airline.getContactNo());
//             pstmt.setString(4, airline.getSupportEmail());
//             if (airline.getFleetSize() == null) {
//                 pstmt.setNull(5, Types.INTEGER);
//             } else {
//                 pstmt.setInt(5, airline.getFleetSize());
//             }
//             pstmt.setString(6, airline.getStatus());
//             pstmt.setString(7, airline.getAirlineCode());

//             int rows = pstmt.executeUpdate();
//             return rows > 0;
//         }
//     }

//     public boolean deleteAirline(String airlineCode) throws SQLException {
//         String sql = "DELETE FROM AIRLINE WHERE airline_code = ?";
//         try (Connection conn = DBConnection.getConnection();
//              PreparedStatement pstmt = conn.prepareStatement(sql)) {
//             pstmt.setString(1, airlineCode);
//             int rows = pstmt.executeUpdate();
//             return rows > 0;
//         }
//     }

//     public List<Airline> getAllAirlines() throws SQLException {
//         String sql = "SELECT * FROM AIRLINE ORDER BY airline_code";
//         List<Airline> list = new ArrayList<>();
//         try (Connection conn = DBConnection.getConnection();
//              PreparedStatement pstmt = conn.prepareStatement(sql);
//              ResultSet rs = pstmt.executeQuery()) {
//             while (rs.next()) {
//                 list.add(mapRow(rs));
//             }
//         }
//         return list;
//     }

//     public List<Airline> getAirlinesByContinent(String continent) throws SQLException {
//         if (continent == null || continent.trim().isEmpty() || "All".equalsIgnoreCase(continent.trim())) {
//             return getAllAirlines();
//         }
//         String sql = "SELECT * FROM AIRLINE WHERE continent = ? ORDER BY airline_code";
//         List<Airline> list = new ArrayList<>();
//         try (Connection conn = DBConnection.getConnection();
//              PreparedStatement pstmt = conn.prepareStatement(sql)) {
//             pstmt.setString(1, continent.trim());
//             try (ResultSet rs = pstmt.executeQuery()) {
//                 while (rs.next()) {
//                     list.add(mapRow(rs));
//                 }
//             }
//         }
//         return list;
//     }

//     private Airline mapRow(ResultSet rs) throws SQLException {
//         int rawFleet = rs.getInt("fleet_size");
//         Integer fleetSize = rs.wasNull() ? null : rawFleet;
//         return new Airline(
//                 rs.getString("airline_code"),
//                 rs.getString("airline_name"),
//                 rs.getString("continent"),
//                 rs.getString("contact_no"),
//                 rs.getString("support_email"),
//                 fleetSize,
//                 rs.getString("status")
//         );
//     }
// }
