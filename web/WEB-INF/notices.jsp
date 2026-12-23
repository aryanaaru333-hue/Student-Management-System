<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%!
    public String escapeHtml(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#x27;");
    }
%>

<%
    List<Map<String, String>> notices =
        (List<Map<String, String>>) request.getAttribute("notices");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Notice & Announcement System</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f1f5f9;
            color: #1e293b;
        }

        .topbar {
            background: linear-gradient(120deg, #1e3a8a, #4f46e5);
            color: white;
            padding: 25px 7%;
        }

        .topbar h1 {
            font-size: 27px;
            margin-bottom: 8px;
        }

        .topbar p {
            color: #dbeafe;
            font-size: 14px;
        }

        .container {
            max-width: 1050px;
            margin: 35px auto;
            padding: 0 20px;
        }

        .section-heading {
            margin-bottom: 20px;
        }

        .section-heading h2 {
            font-size: 22px;
            margin-bottom: 7px;
        }

        .section-heading p {
            color: #64748b;
            font-size: 14px;
        }

        .form-card, .published-section {
            background: white;
            padding: 28px;
            border-radius: 12px;
            box-shadow: 0 4px 18px rgba(15,23,42,0.06);
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-weight: 600;
            margin-bottom: 9px;
            font-size: 14px;
        }

        input, textarea {
            width: 100%;
            padding: 13px 14px;
            border: 1px solid #cbd5e1;
            border-radius: 7px;
            font-size: 14px;
            font-family: Arial, sans-serif;
            outline: none;
        }

        input:focus, textarea:focus {
            border-color: #4f46e5;
        }

        textarea {
            min-height: 130px;
            resize: vertical;
        }

        .publish-btn {
            background: linear-gradient(120deg, #2563eb, #4f46e5);
            color: white;
            padding: 13px 25px;
            border: none;
            border-radius: 7px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
        }

        .notice-card {
            border: 1px solid #e2e8f0;
            border-left: 5px solid #4f46e5;
            padding: 22px;
            border-radius: 9px;
            margin-top: 18px;
            background: #ffffff;
        }

        .notice-card h3 {
            font-size: 18px;
            margin-bottom: 12px;
            color: #1e293b;
        }

        .notice-message {
            color: #475569;
            font-size: 14px;
            line-height: 1.7;
            white-space: pre-wrap;
            overflow-wrap: anywhere;
        }

        .notice-date {
            display: block;
            margin-top: 14px;
            padding-top: 10px;
            border-top: 1px solid #e2e8f0;
            font-size: 11px;
            color: #64748b;
        }

        .delete-btn {
            margin-top: 14px;
            background: #dc2626;
            color: white;
            border: none;
            border-radius: 6px;
            padding: 9px 18px;
            font-size: 13px;
            cursor: pointer;
        }

        .delete-btn:hover {
            background: #b91c1c;
        }

        .empty-message {
            padding: 30px;
            text-align: center;
            background: #f8fafc;
            border-radius: 8px;
            color: #64748b;
        }

        .back-link {
            display: inline-block;
            margin: 5px 0 30px;
            color: #4f46e5;
            font-weight: 600;
            text-decoration: none;
            font-size: 14px;
        }

        @media (max-width: 600px) {
            .topbar {
                padding: 22px 20px;
            }

            .topbar h1 {
                font-size: 22px;
            }

            .container {
                margin-top: 22px;
            }

            .form-card, .published-section {
                padding: 19px;
            }

            .publish-btn {
                width: 100%;
            }
        }
    </style>
</head>

<body>

<div class="topbar">
    <h1>Notice & Announcement System</h1>
    <p>Student Management System | Admin Dashboard</p>
</div>

<div class="container">

    <div class="section-heading">
        <h2>Create New Announcement</h2>
        <p>Share important information with students.</p>
    </div>

    <div class="form-card">

        <form action="<%= request.getContextPath() %>/notices"
              method="post">

            <div class="form-group">
                <label>Notice Title</label>
                <input type="text"
                       name="title"
                       maxlength="150"
                       placeholder="Enter notice title"
                       required>
            </div>

            <div class="form-group">
                <label>Notice Description</label>
                <textarea name="message"
                          placeholder="Write your announcement here..."
                          required></textarea>
            </div>

            <button type="submit" class="publish-btn">
                Publish Announcement
            </button>

        </form>

    </div>

    <div class="published-section">

        <div class="section-heading">
            <h2>Published Announcements</h2>
            <p>All recently published notices are displayed below.</p>
        </div>

        <% if (notices == null || notices.isEmpty()) { %>

            <div class="empty-message">
                No announcements available yet.
            </div>

        <% } else { %>

            <% for (Map<String, String> notice : notices) { %>

                <div class="notice-card">

                    <h3>
                        <%= escapeHtml(notice.get("title")) %>
                    </h3>

                    <p class="notice-message"><%= escapeHtml(notice.get("message")) %></p>

                    <small class="notice-date">
                        Published: <%= escapeHtml(notice.get("created_at")) %>
                    </small>

                    <form action="<%= request.getContextPath() %>/notices"
                          method="post"
                          onsubmit="return confirm('Are you sure you want to delete this notice?');">

                        <input type="hidden" name="action" value="delete">

                        <input type="hidden" name="id"
                               value="<%= escapeHtml(notice.get("id")) %>">

                        <button type="submit" class="delete-btn">
                            Delete Notice
                        </button>

                    </form>

                </div>

            <% } %>

        <% } %>

    </div>

    <a class="back-link"
       href="<%= request.getContextPath() %>/viewStudents">
        Back to Student Records
    </a>

</div>

</body>
</html>