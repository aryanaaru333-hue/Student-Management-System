package com.student.database;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static final String URL =
            "jdbc:mysql://localhost:3306/student_db";

    private static final String USER = "root";

    private static final String PASSWORD =
            System.getenv("STUDENT_DB_PASSWORD");

    public static Connection getConnection() {

        try {
            if (PASSWORD == null || PASSWORD.isEmpty()) {
                throw new RuntimeException(
                    "Database password environment variable is missing!"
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