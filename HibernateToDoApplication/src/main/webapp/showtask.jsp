<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Task List</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #1e3c72, #8e44ad);
        min-height: 100vh;
        display: flex;
        flex-direction: column;
    }

    .container {
        flex: 1;
        display: flex;
        justify-content: center;
        align-items: flex-start;
        padding: 40px 20px;
    }

    .card {
        background: #ffffff;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
        width: 100%;
        max-width: 1000px;
        animation: fadeIn 0.8s ease-in-out;
        overflow: hidden;
    }

    .card-header {
        background: #3498db; /* Blue accent */
        color: white;
        padding: 15px 25px;
        font-size: 20px;
        font-weight: bold;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .card-header a {
        background: white;
        color: #3498db;
        padding: 8px 14px;
        border-radius: 8px;
        text-decoration: none;
        font-size: 14px;
        font-weight: bold;
        transition: 0.3s;
    }

    .card-header a:hover {
        background: #f1f1f1;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        font-size: 14px;
    }

    thead {
        background: #212121;
        color: white;
    }

    th, td {
        padding: 12px 15px;
        text-align: center;
        border-bottom: 1px solid #e0e0e0;
    }

    tbody tr:hover {
        background: #f9f9f9;
        transition: 0.3s;
    }

    .btn {
        padding: 6px 12px;
        border-radius: 6px;
        font-size: 13px;
        text-decoration: none;
        font-weight: bold;
        transition: 0.3s;
    }

    .btn-warning {
        background: #ffc107;
        color: #212121;
    }

    .btn-warning:hover {
        background: #e0a800;
    }

    .btn-danger {
        background: #dc3545;
        color: white;
    }

    .btn-danger:hover {
        background: #b02a37;
    }

    .footer {
        background: #000000;
        color: #f5f5f5;
        text-align: center;
        padding: 15px;
        font-size: 13px;
        letter-spacing: 0.5px;
    }

    .footer b {
        color: #3498db;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>

    <div class="container">
        <div class="card">
            <div class="card-header">
                <span>📋 List of Tasks</span>
                <a href="index.jsp">➕ Add Task</a>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Task Name</th>
                                <th>Description</th>
                                <th>Target Date</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="task" items="${taskList}">
                                <tr>
                                    <td>${task.taskId}</td>
                                    <td>${task.taskName}</td>
                                    <td>${task.taskDescription}</td>
                                    <td><fmt:formatDate value="${task.taskTargetDate}" type="date" pattern="dd-MM-yyyy" /></td>
                                    <td>
                                        <a href="TaskController?action=edit&id=${task.taskId}" class="btn btn-warning">✏️ Edit</a>
                                        <a href="TaskController?action=delete&id=${task.taskId}" class="btn btn-danger">🗑️ Delete</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <div class="footer">
        © Full Stack Java Developer @2025 | Developed By <b>Kiran Jadhav</b>
    </div>

</body>
</html>
