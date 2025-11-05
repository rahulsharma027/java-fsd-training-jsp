package com.cisco.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

import com.mysql.cj.jdbc.Driver;

public class JdbcUtil {
	public static Connection getConnection() throws ClassNotFoundException, SQLException{
		Class.forName(Driver.class.getName());
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cisco_db","root","admin123");
		return con;
	}
}
