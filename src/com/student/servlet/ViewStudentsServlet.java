package com.student.servlet;

import com.student.database.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/viewStudents")
public class ViewStudentsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, String>> students = new ArrayList<>();

        String sql = "SELECT * FROM students ORDER BY id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Map<String, String> student = new LinkedHashMap<>();

                student.put("id", rs.getString("id"));
                student.put("name", rs.getString("name"));
                student.put("email", rs.getString("email"));
                student.put("course", rs.getString("course"));
                student.put("city", rs.getString("city"));

                students.add(student);
            }

            request.setAttribute("students", students);

        } catch (Exception e) {

            e.printStackTrace();
            request.setAttribute(
                "errorMessage",
                "Unable to load student records. Please try again."
            );
        }

        request.getRequestDispatcher("/viewStudents.jsp")
               .forward(request, response);
    }
}