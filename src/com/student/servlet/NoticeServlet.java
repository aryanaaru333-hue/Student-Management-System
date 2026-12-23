package com.student.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.HashMap;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.student.database.DBConnection;

@WebServlet("/notices")
public class NoticeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, String>> notices = new ArrayList<>();

        String sql = "SELECT * FROM notices ORDER BY created_at DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Map<String, String> notice = new HashMap<>();

                notice.put("id", String.valueOf(rs.getInt("id")));
                notice.put("title", rs.getString("title"));
                notice.put("message", rs.getString("message"));
                notice.put("created_at",
                        String.valueOf(rs.getTimestamp("created_at")));

                notices.add(notice);
            }

            request.setAttribute("notices", notices);

            request.getRequestDispatcher("/WEB-INF/notices.jsp")
                   .forward(request, response);

        } catch (Exception e) {

            getServletContext().log("Unable to load notices", e);

            response.sendError(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                "Unable to load notices"
            );
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        // DELETE NOTICE
        if ("delete".equals(action)) {

            String id = request.getParameter("id");

            if (id == null || !id.matches("\\d+")) {
                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid notice ID."
                );
                return;
            }

            String sql = "DELETE FROM notices WHERE id = ?";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setInt(1, Integer.parseInt(id));

                ps.executeUpdate();

                response.sendRedirect(
                    request.getContextPath() + "/notices"
                );

            } catch (Exception e) {

                getServletContext().log("Unable to delete notice", e);

                response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Unable to delete notice"
                );
            }

            return;
        }

        // PUBLISH NEW NOTICE
        String title = request.getParameter("title");
        String message = request.getParameter("message");

        if (title == null || title.trim().isEmpty()
                || message == null || message.trim().isEmpty()
                || title.trim().length() > 150) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Please enter a valid title and message."
            );
            return;
        }

        String sql = "INSERT INTO notices (title, message) VALUES (?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, title.trim());
            ps.setString(2, message.trim());

            ps.executeUpdate();

            response.sendRedirect(
                request.getContextPath() + "/notices"
            );

        } catch (Exception e) {

            getServletContext().log("Unable to save notice", e);

            response.sendError(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                "Unable to save notice"
            );
        }
    }
}