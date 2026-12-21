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

@WebServlet("/addStudent")
public class AddStudentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String course = request.getParameter("course");
        String city = request.getParameter("city");

        String sql = "INSERT INTO students (name, email, course, city) VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, course);
            ps.setString(4, city);

            int result = ps.executeUpdate();

            if (result > 0) {
                response.getWriter().println(
                    "<h2>Student Added Successfully!</h2>"
                );
            }

        } 
        catch (Exception e) {
    e.printStackTrace();

    response.getWriter().println(
        "<h2>Error: " + e.getClass().getSimpleName() + "</h2>"
    );

    response.getWriter().println(
        "<p>" + e.getMessage() + "</p>"
    );
}
    }
}