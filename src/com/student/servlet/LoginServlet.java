package com.student.servlet;

import com.student.database.DBConnection;
import com.student.database.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || password == null ||
            username.trim().isEmpty() || password.isEmpty()) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp?error=1"
            );
            return;
        }

        String sql =
            "SELECT id, password FROM admins WHERE username = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username.trim());

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next() &&
                    PasswordUtil.verifyPassword(
                        password, rs.getString("password"))) {

                    HttpSession oldSession = request.getSession(false);

                    if (oldSession != null) {
                        oldSession.invalidate();
                    }

                    HttpSession session = request.getSession(true);
                    request.changeSessionId();

                    session.setAttribute("adminId", rs.getInt("id"));
                    session.setAttribute("adminUsername", username.trim());
                    session.setMaxInactiveInterval(15 * 60);

                    response.sendRedirect(
                        request.getContextPath() + "/viewStudents"
                    );

                } else {
                    response.sendRedirect(
                        request.getContextPath() + "/login.jsp?error=1"
                    );
                }
            }

        } catch (Exception e) {
            getServletContext().log("Admin login failed", e);
            response.sendError(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                "Login service temporarily unavailable."
            );
        }
    }
}