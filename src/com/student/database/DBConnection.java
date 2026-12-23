package com.student.database;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static final String URL =
            System.getenv("DB_URL");

    private static final String USER =
            System.getenv("DB_USER");

    private static final String PASSWORD =
            System.getenv("DB_PASSWORD");

    public static Connection getConnection() {

        try {
            if (URL == null || USER == null || PASSWORD == null) {
                throw new RuntimeException(
                    "Database environment variables are missing!"
                );
            }

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection connection =
                    DriverManager.getConnection(URL, USER, PASSWORD);

            System.out.println("Database Connected Successfully!");

            return connection;

        } catch (Exception e) {
            throw new RuntimeException(
                "Database connection failed: " + e.getMessage(), e
            );
        }
    }
}