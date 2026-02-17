<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="midterm.aa.model.EmploymentApplication" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Submitted</title>
<style>
    body { font-family: Arial, sans-serif; background:#f6f6f6; }
    .box { width: 720px; margin: 30px auto; background:#fff; border:1px solid #ccc; padding: 18px; }
    .row { margin: 10px 0; }
</style>
</head>
<body>
<div class="box">
    <h2>Application Submitted</h2>

    <%
        EmploymentApplication app = (EmploymentApplication) request.getAttribute("app");
    %>

    <div class="row"><b>Full Name:</b> <%= app.getFullName() %></div>
    <div class="row"><b>Contact Number:</b> <%= app.getContactNumber() %></div>
    <div class="row"><b>Email:</b> <%= app.getEmail() %></div>
    <div class="row"><b>Date Available:</b> <%= app.getDateAvailable() %></div>
    <div class="row"><b>Salary:</b> <%= app.getSalary() %></div>

    <p><a href="index.jsp">Back to form</a></p>
</div>
</body>
</html>
