<%@ page contentType="text/html;charset=UTF-8" %>

<%
    String id = String.valueOf(request.getAttribute("id"));
    String name = (String) request.getAttribute("name");
    String email = (String) request.getAttribute("email");
    String course = (String) request.getAttribute("course");
    String city = (String) request.getAttribute("city");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Student</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="page-container">

    <header class="header">
        <div class="logo">SMS</div>
        <div>
            <h1>Student Management System</h1>
            <p>Update student information</p>
        </div>
    </header>

    <main class="form-card">

        <div class="card-heading">
            <span class="eyebrow">STUDENT PORTAL</span>
            <h2>Edit Student</h2>
            <p>Update the student details below.</p>
        </div>

        <form action="editStudent" method="post">

            <input type="hidden" name="id"
                   value="<%= id %>">

            <div class="form-group">
                <label>Student Name</label>
                <input type="text" name="name"
                       value="<%= name %>" required>
            </div>

            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email"
                       value="<%= email %>" required>
            </div>

            <div class="form-group">
                <label>Course</label>

                <select name="course" required>
                    <option value="BCA" <%= "BCA".equals(course) ? "selected" : "" %>>BCA</option>
                    <option value="B.Tech" <%= "B.Tech".equals(course) ? "selected" : "" %>>B.Tech</option>
                    <option value="MBA" <%= "MBA".equals(course) ? "selected" : "" %>>MBA</option>
                    <option value="MCA" <%= "MCA".equals(course) ? "selected" : "" %>>MCA</option>
                    <option value="BBA" <%= "BBA".equals(course) ? "selected" : "" %>>BBA</option>
                    <option value="B.Com" <%= "B.Com".equals(course) ? "selected" : "" %>>B.Com</option>
                    <option value="B.Sc" <%= "B.Sc".equals(course) ? "selected" : "" %>>B.Sc</option>
                </select>
            </div>

            <div class="form-group">
                <label>City</label>
                <input type="text" name="city"
                       value="<%= city %>" required>
            </div>

            <button type="submit" class="submit-btn">
                Update Student <span>→</span>
            </button>

        </form>

        <p class="card-footer">
            <a href="viewStudents"
               style="color:#3478db;text-decoration:none;">
               ← Back to Students
            </a>
        </p>

    </main>

</div>

</body>
</html>