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

@WebServlet("/editStudent")
public class EditStudentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        if (id == null || !id.matches("\\d+")) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        String sql = "SELECT * FROM students WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, Integer.parseInt(id));

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    request.setAttribute("id", rs.getInt("id"));
                    request.setAttribute("name", rs.getString("name"));
                    request.setAttribute("email", rs.getString("email"));
                    request.setAttribute("course", rs.getString("course"));
                    request.setAttribute("city", rs.getString("city"));

                    request.getRequestDispatcher("/editStudent.jsp")
                           .forward(request, response);
                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND,
                                       "Student not found");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String course = request.getParameter("course");
        String city = request.getParameter("city");

        if (id == null || !id.matches("\\d+") ||
            name == null || name.trim().isEmpty() ||
            email == null || !email.trim().matches(
                "^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$") ||
            course == null ||
            !java.util.Arrays.asList(
                "BCA", "B.Tech", "MBA", "MCA",
                "BBA", "B.Com", "B.Sc"
            ).contains(course) ||
            city == null || city.trim().isEmpty()) {

            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                               "Please enter valid student details.");
            return;
        }

        String sql = "UPDATE students SET name=?, email=?, course=?, city=? WHERE id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, name.trim());
            ps.setString(2, email.trim());
            ps.setString(3, course);
            ps.setString(4, city.trim());
            ps.setInt(5, Integer.parseInt(id));

            int result = ps.executeUpdate();

            if (result > 0) {
                response.sendRedirect(
                    request.getContextPath() + "/viewStudents"
                );
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND,
                                   "Student not found");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}