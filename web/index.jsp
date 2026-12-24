<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="com.student.database.DBConnection" %>

<%!
    public String escapeHtml(String value) {
        if (value == null) return "";

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    List<Map<String, String>> notices = new ArrayList<>();

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(
             "SELECT title, message, created_at FROM notices ORDER BY created_at DESC"
         );
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            Map<String, String> notice = new HashMap<>();
            notice.put("title", rs.getString("title"));
            notice.put("message", rs.getString("message"));
            notice.put("created_at", rs.getString("created_at"));
            notices.add(notice);
        }

    } catch (Exception e) {
        application.log("Unable to load notices", e);
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Student Management System</title>

    <link rel="stylesheet" href="style.css">

    <style>
        /* Clickable SMS Logo */
        .logo {
            cursor: pointer;
        }

        .logo:hover {
            transform: scale(1.05);
        }

        /* Notice Popup Background */
        .notice-modal {
            display: none;
            position: fixed;
            z-index: 1000;
            inset: 0;
            background: rgba(15, 23, 42, 0.70);
            padding: 20px;
            align-items: center;
            justify-content: center;
        }

        .notice-modal.show {
            display: flex;
        }

        /* Popup Box */
        .notice-modal-content {
            position: relative;
            width: 100%;
            max-width: 700px;
            max-height: 85vh;
            overflow-y: auto;
            background: white;
            border-radius: 14px;
            padding: 30px;
            box-shadow: 0 15px 45px rgba(0,0,0,0.25);
        }

        .notice-modal-content h2 {
            color: #1e293b;
            margin: 10px 40px 10px 0;
        }

        /* Cross Button */
        .notice-close-btn {
            position: absolute;
            top: 15px;
            right: 15px;
            border: none;
            background: #eef2ff;
            color: #1e3a8a;
            width: 38px;
            height: 38px;
            border-radius: 50%;
            font-size: 27px;
            cursor: pointer;
        }

        .notice-close-btn:hover {
            background: #dbeafe;
        }

        .announcement-subtitle {
            color: #64748b;
            margin-bottom: 20px;
        }

        /* Notice Card */
        .announcement-card {
            background: #f8fafc;
            border-left: 4px solid #4f46e5;
            border-radius: 8px;
            padding: 16px;
            margin-bottom: 15px;
        }

        .announcement-card h3 {
            color: #1e293b;
            margin: 0 0 10px;
        }

        .announcement-message {
            color: #475569;
            white-space: pre-wrap;
            overflow-wrap: anywhere;
        }

        .announcement-date {
            color: #64748b;
        }

        .no-announcement {
            background: #f1f5f9;
            padding: 20px;
            border-radius: 8px;
            text-align: center;
            color: #64748b;
        }

        @media(max-width: 600px) {
            .notice-modal-content {
                padding: 22px 17px;
            }

            .notice-modal {
                padding: 12px;
            }
        }
    </style>
</head>

<body>

    <div class="page-container">

        <header class="header">

            <a href="viewStudents" class="add-student-btn">
                View Students
            </a>

            <!-- Click SMS Logo to Open Notices -->
           <button type="button"class="logo"onclick="openNoticeModal()"style="border: none; font-family: Arial;">SMS</button>

            <div>
                <h1>Student Management System</h1>
                <p>Manage your student records easily</p>
            </div>

        </header>

        <!-- Notice Popup -->
        <div id="noticeModal" class="notice-modal" aria-hidden="true">

            <div class="notice-modal-content"
                 role="dialog"
                 aria-modal="true"
                 aria-labelledby="noticeModalTitle">

                <button type="button"
                        class="notice-close-btn"
                        onclick="closeNoticeModal()"
                        aria-label="Close">
                    &times;
                </button>

                <h2 id="noticeModalTitle">
                    Latest Notices & Announcements
                </h2>

                <p class="announcement-subtitle">
                    Important updates for all students.
                </p>

                <% if (notices.isEmpty()) { %>

                    <div class="no-announcement">
                        No announcements available right now.
                    </div>

                <% } else { %>

                    <% for (Map<String, String> notice : notices) { %>

                        <div class="announcement-card">

                            <h3>
                                <%= escapeHtml(notice.get("title")) %>
                            </h3>

                            <p class="announcement-message">
                                <%= escapeHtml(notice.get("message")) %>
                            </p>

                            <small class="announcement-date">
                                Published:
                                <%= escapeHtml(notice.get("created_at")) %>
                            </small>

                        </div>

                    <% } %>

                <% } %>

            </div>
        </div>

        <!-- Add Student Form -->
        <main class="form-card">

            <div class="card-heading">

                <span class="eyebrow">STUDENT PORTAL</span>

                <h2>Add New Student</h2>

                <p>Enter student details to create a new record.</p>

            </div>

            <form action="<%= request.getContextPath() %>/addStudent" method="post">

                <div class="form-group">
                    <label>Student Name</label>
                    <input type="text"
                           name="name"
                           placeholder="Enter full name"
                           required>
                </div>

                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email"
                           name="email"
                           placeholder="example@email.com"
                           required>
                </div>

                <div class="form-group">
                    <label>Course</label>

                    <select name="course" required>
                        <option value="" disabled selected>
                            Select Your Course
                        </option>
                        <option value="BCA">BCA</option>
                        <option value="B.Tech">B.Tech</option>
                        <option value="MBA">MBA</option>
                        <option value="MCA">MCA</option>
                        <option value="BBA">BBA</option>
                        <option value="B.Com">B.Com</option>
                        <option value="B.Sc">B.Sc</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>City</label>
                    <input type="text"
                           name="city"
                           placeholder="Enter your city"
                           required>
                </div>

                <button type="submit" class="submit-btn"> Add Student </button>

            </form>

            <p class="card-footer">
                Student Management System 2026
            </p>

        </main>

    </div>

    <script>
        function openNoticeModal() {
            const modal = document.getElementById("noticeModal");

            modal.classList.add("show");
            modal.setAttribute("aria-hidden", "false");
        }

        function closeNoticeModal() {
            const modal = document.getElementById("noticeModal");

            modal.classList.remove("show");
            modal.setAttribute("aria-hidden", "true");
        }

        // Close when clicking outside popup
        document.getElementById("noticeModal").addEventListener(
            "click",
            function(event) {
                if (event.target === this) {
                    closeNoticeModal();
                }
            }
        );

        // Close using Escape key
        document.addEventListener("keydown", function(event) {
            if (event.key === "Escape") {
                closeNoticeModal();
            }
        });
    </script>

</body>
</html>