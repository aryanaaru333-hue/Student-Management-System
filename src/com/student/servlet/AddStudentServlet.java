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
import java.util.Arrays;
import java.util.List;

@WebServlet("/addStudent")
public class AddStudentServlet extends HttpServlet {

    private void showResult(HttpServletRequest request,
                            HttpServletResponse response,
                            String title,
                            String message,
                            boolean success)
            throws IOException {

        String contextPath = request.getContextPath();

        response.setContentType("text/html;charset=UTF-8");

        response.getWriter().println(
            "<!DOCTYPE html>" +
            "<html lang='en'>" +
            "<head>" +
            "<meta charset='UTF-8'>" +
            "<meta name='viewport' content='width=device-width, initial-scale=1.0'>" +
            "<title>" + title + "</title>" +
            "<link rel='stylesheet' href='" + contextPath + "/style.css'>" +

            "<style>" +
            ".result-card { position: relative; }" +
            ".close-result {" +
            "position: absolute;" +
            "top: 12px;" +
            "right: 16px;" +
            "font-size: 30px;" +
            "color: #555;" +
            "text-decoration: none;" +
            "font-weight: bold;" +
            "line-height: 1;" +
            "cursor: pointer;" +
            "}" +
            ".close-result:hover { color: #e74c3c; }" +
            "</style>" +

            "</head>" +
            "<body class='result-page'>" +

            "<main class='result-card'>" +

            "<a href='" + contextPath +
            "/index.jsp' class='close-result' aria-label='Close'>&times;</a>" +

            "<div class='result-icon " +
            (success ? "success-icon" : "error-icon") + "'>" +
            (success ? "&#10003;" : "!") +
            "</div>" +

            "<h1 class='result-title'>" + title + "</h1>" +
            "<p class='result-message'>" + message + "</p>" +

            "</main>" +
            "</body></html>"
        );
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String course = request.getParameter("course");
        String city = request.getParameter("city");

        if (name == null || name.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            course == null || course.trim().isEmpty() ||
            city == null || city.trim().isEmpty()) {

            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            showResult(request, response,
                "Missing Details",
                "Please fill in all student details.",
                false);
            return;
        }

        name = name.trim();
        email = email.trim();
        city = city.trim();

        String emailPattern =
            "^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$";

        if (!email.matches(emailPattern)) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            showResult(request, response,
                "Invalid Email",
                "Please enter a valid email address.",
                false);
            return;
        }

        List<String> validCourses = Arrays.asList(
            "BCA", "B.Tech", "MBA", "MCA",
            "BBA", "B.Com", "B.Sc"
        );

        if (!validCourses.contains(course)) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            showResult(request, response,
                "Invalid Course",
                "Please select a valid course.",
                false);
            return;
        }

        String sql = "INSERT INTO students (name, email, course, city) VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, course);
            ps.setString(4, city);

            int result = ps.executeUpdate();

            if (result > 0) {
                showResult(request, response,
                    "Student Added Successfully!",
                    "The student record has been saved successfully.",
                    true);
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);

            showResult(request, response,
                "Something Went Wrong",
                "We could not save the student record. Please try again.",
                false);
        }
    }
}