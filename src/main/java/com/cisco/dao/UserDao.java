package com.cisco.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cisco.beans.User;

public class UserDao {
    public static User findUser(String username, String password) {
        String sql = "select * from users where username = ? and password = ?";
        User user = null;

        try (Connection con = JdbcUtil.getConnection();
             PreparedStatement pstmt = con.prepareStatement(sql)) {

            pstmt.setString(1, username);
            pstmt.setString(2, password);

            try (ResultSet rs = pstmt.executeQuery()) {
                
                if (rs.next()) {
                    String dbUsername = rs.getString("username");
                    String dbPassword = rs.getString("password");
                    user = new User(dbUsername, dbPassword);
                }
            }

        } catch (Exception e) {
            System.err.println("Error finding user: " + e.getMessage());
            e.printStackTrace();
        }

        return user;
    }
}