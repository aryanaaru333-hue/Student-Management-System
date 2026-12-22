package com.student.database;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.Scanner;

public class CreateAdmin {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        try {
            System.out.print("Enter Admin Username: ");
            String username = sc.nextLine().trim();

            System.out.print("Enter Admin Password: ");
            String password = sc.nextLine();

            if (username.isEmpty() || password.length() < 12) {
                System.out.println(
                    "Username required and password must be at least 12 characters."
                );
                return;
            }

            String hashedPassword =
                    PasswordUtil.hashPassword(password);

            String sql =
                "INSERT INTO admins (username, password) VALUES (?, ?)";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, username);
                ps.setString(2, hashedPassword);

                ps.executeUpdate();

                System.out.println("Admin Created Successfully!");
            }

        } catch (Exception e) {
            System.out.println(
                "Admin creation failed. Username may already exist."
            );
            e.printStackTrace();
        }
    }
}