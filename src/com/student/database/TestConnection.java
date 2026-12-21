package com.student.database;

import java.sql.Connection;

public class TestConnection {

    public static void main(String[] args) {

        Connection con = DBConnection.getConnection();

        if (con != null) {
            System.out.println("MySQL Connection Successful!");
        } else {
            System.out.println("MySQL Connection Failed!");
        }
    }
}