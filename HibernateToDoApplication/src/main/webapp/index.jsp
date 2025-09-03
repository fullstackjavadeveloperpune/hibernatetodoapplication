<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Task Management - Add Task</title>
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

    .page-header {
        text-align: center;
        padding: 30px 15px;
        color: #fff;
        font-size: 32px;
        font-weight: bold;
        letter-spacing: 1px;
        text-shadow: 0 3px 6px rgba(0,0,0,0.3);
        animation: fadeDown 1s ease-in-out;
    }

    .container {
        flex: 1;
        display: flex;
        justify-content: center;
        align-items: flex-start;
        padding: 20px;
    }

    .card {
        background: #ffffff;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
        width: 100%;
        max-width: 600px;
        animation: fadeIn 0.8s ease-in-out;
        overflow: hidden;
    }

    .card-header {
        background: #3498db;
        color: white;
        padding: 15px 25px;
        font-size: 20px;
        font-weight: bold;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .card-body {
        padding: 25px;
    }

    label {
        display: block;
        margin-bottom: 8px;
        font-weight: 600;
        color: #34495e;
    }

    input[type="text"],
    input[type="date"] {
        width: 100%;
        padding: 10px;
        border: 1px solid #dcdcdc;
        border-radius: 8px;
        margin-bottom: 20px;
        font-size: 14px;
        transition: 0.3s ease;
    }

    input[type="text"]:focus,
    input[type="date"]:focus {
        border-color: #3498db;
        outline: none;
        box-shadow: 0 0 6px rgba(52, 152, 219, 0.4);
    }

    .btn {
        width: 100%;
        padding: 12px;
        background: #3498db;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        font-weight: bold;
        color: #fff;
        cursor: pointer;
        transition: 0.3s ease;
    }

    .btn:hover {
        background: #2980b9;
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
    @keyframes fadeDown {
        from { opacity: 0; transform: translateY(-20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>

    <!-- Page Heading -->
    <div class="page-header">
        📝 To-Do Application
    </div>

    <div class="container">
        <div class="card">
            <div class="card-header">
                ➕ Add New Task
            </div>
            <div class="card-body">
                <form action="TaskController" method="get">
                    <label for="taskname">Task Name</label>
                    <input type="text" id="taskname" name="taskname" required>

                    <label for="taskdescription">Task Description</label>
                    <input type="text" id="taskdescription" name="taskdescription" required>

                    <label for="tasktargetdate">Task Target Date</label>
                    <input type="date" id="tasktargetdate" name="tasktargetdate" required>

                    <input type="submit" class="btn" value="Add Task">
                </form>
            </div>
        </div>
    </div>

    <div class="footer">
        © Full Stack Java Developer @2025 | Developed By <b>Kiran Jadhav</b>
    </div>

</body>
</html>
