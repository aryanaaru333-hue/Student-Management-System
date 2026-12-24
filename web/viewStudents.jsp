<%@ page import="java.util.List,java.util.Map" %>

    <%! public String escapeHtml(String value) { if (value==null) return "" ; return value.replace("&", "&amp;" )
        .replace("<", "&lt;" ) .replace(">", "&gt;")
        .replace("\"", "&quot;")
        .replace("'", "&#39;");
        }
        %>

        <% List<Map<String, String>> students =
            (List<Map<String, String>>) request.getAttribute("students");

                String errorMessage =
                (String) request.getAttribute("errorMessage");

                String contextPath = request.getContextPath();
                %>

                <!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">

                    <title>View Students</title>

                    <link rel="stylesheet" href="<%= contextPath %>/style.css">
                </head>

                <body>

                    <div class="students-container">

                        <div class="students-header">

                            <div>
                                <span class="eyebrow">STUDENT PORTAL</span>

                                <h1>Student Records</h1>
                                

                                <p>Manage all your student information.</p>
                            </div>

                            <div style="display:flex; gap:12px; align-items:center; flex-wrap:wrap;">

                                <a href="<%= contextPath %>/index.jsp" class="add-student-btn">+ Add Student</a>

                                <a href="<%= contextPath %>/notices" class="edit-btn">Notice & Announcement</a>

                                <a href="<%= contextPath %>/logout" class="edit-btn">Logout</a>

                            </div>

                        </div>

                        <% if (errorMessage !=null) { %>

                            <p class="error-message">
                                <%= escapeHtml(errorMessage) %>
                            </p>

                            <% } else if (students==null || students.isEmpty()) { %>

                                <div class="empty-message">

                                    <h2>No Students Found</h2>

                                    <p>Start by adding your first student.</p>

                                    <a href="<%= contextPath %>/index.jsp" class="add-student-btn">
                                        Add Student
                                    </a>

                                </div>

                                <% } else { %>

                                    <div class="table-card">

                                        <div class="table-scroll">

                                            <table class="student-table">

                                                <thead>
                                                    <tr>
                                                        <th>ID</th>
                                                        <th>Name</th>
                                                        <th>Email</th>
                                                        <th>Course</th>
                                                        <th>City</th>
                                                        <th>Action</th>
                                                    </tr>
                                                </thead>

                                                <tbody>

                                                    <% for (Map<String, String> student : students) { %>

                                                        <tr>

                                                            <td>
                                                                <%= escapeHtml(student.get("id")) %>
                                                            </td>

                                                            <td>
                                                                <%= escapeHtml(student.get("name")) %>
                                                            </td>

                                                            <td>
                                                                <%= escapeHtml(student.get("email")) %>
                                                            </td>

                                                            <td>
                                                                <span class="course-badge">
                                                                    <%= escapeHtml(student.get("course")) %>
                                                                </span>
                                                            </td>

                                                            <td>
                                                                <%= escapeHtml(student.get("city")) %>
                                                            </td>

                                                            <td>
                                                                <div
                                                                    style="display:flex; gap:10px; align-items:center;">

                                                                   <a class="edit-btn" href="<%= contextPath %>/editStudent?id=<%= escapeHtml(student.get("id")) %>">Edit</a>

                                                                    <form action="<%= contextPath %>/deleteStudent"
                                                                        method="post" style="display:inline;"
                                                                        onsubmit="return confirm('Are you sure you want to delete this student?');">

                                                                       <input type="hidden" name="id" value="<%= escapeHtml(student.get("id")) %>">

                                                                        <button type="submit" class="delete-btn">
                                                                            Delete
                                                                        </button>

                                                                    </form>

                                                                </div>
                                                            </td>

                                                        </tr>

                                                        <% } %>

                                                </tbody>

                                            </table>

                                        </div>

                                    </div>

                                    <p class="total-students">
                                        Total Students:
                                        <strong>
                                            <%= students.size() %>
                                        </strong>
                                    </p>

                                    <% } %>

                    </div>

                </body>

                </html>