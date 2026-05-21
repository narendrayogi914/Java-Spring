package com.demo;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    // Bean properties for Spring injection
    private String url;
    private String username;
    private String password;
    private String driverClass;

    // Default constructor (required for Spring bean)
    public DBConnection() {
    }

    // Parameterized constructor
    public DBConnection(String url, String username, String password, String driverClass) {
        this.url = url;
        this.username = username;
        this.password = password;
        this.driverClass = driverClass;
    }

    // Getters and Setters for Spring property injection
    public String getUrl() {
        return url;
    }

    public void setUrl(String url) {
        this.url = url;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getDriverClass() {
        return driverClass;
    }

    public void setDriverClass(String driverClass) {
        this.driverClass = driverClass;
    }

    // Get connection using bean properties
    public Connection getConnection() {
        Connection con = null;

        try {
            Class.forName(driverClass);
            con = DriverManager.getConnection(url, username, password);
        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }

    // Legacy static method for backward compatibility
    public static Connection getConnection(String url, String username, String password, String driver) {
        Connection con = null;

        try {
            Class.forName(driver);
            con = DriverManager.getConnection(url, username, password);
        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}