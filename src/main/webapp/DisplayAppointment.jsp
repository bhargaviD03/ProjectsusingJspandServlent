
<%@ page import="model.AppointmentModel" %>
<%@ page import="java.util.ArrayList" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Appointment Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        background: #f1f5fb;
        font-family: 'Segoe UI', sans-serif;
        min-height: 100vh;
    }

    .navbar {
        background: #172554;
        padding: 18px 40px;
        color: white;
        box-shadow: 0 3px 12px rgba(0,0,0,0.12);
    }

    .navbar h2 {
        font-size: 23px;
        font-weight: 700;
        margin: 0;
    }

    .dashboard-container {
        width: 94%;
        max-width: 1400px;
        margin: 40px auto;
    }

    .dashboard-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 15px;
        margin-bottom: 25px;
    }

    .dashboard-header h1 {
        color: #172554;
        font-size: 29px;
        font-weight: 700;
    }

    .dashboard-header p {
        color: #64748b;
        margin: 5px 0 0;
    }

    .new-btn {
        background: #1e40af;
        color: white;
        padding: 12px 22px;
        border-radius: 9px;
        text-decoration: none;
        font-weight: 600;
        transition: 0.3s;
    }

    .new-btn:hover {
        background: #172554;
        color: white;
        transform: translateY(-2px);
    }

    .table-container {
        background: white;
        padding: 25px;
        border-radius: 15px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.07);
        overflow-x: auto;
    }

    .table {
        margin: 0;
        min-width: 850px;
        vertical-align: middle;
    }

    .table thead th {
        background: #172554;
        color: white;
        padding: 16px 13px;
        font-size: 14px;
        font-weight: 600;
        white-space: nowrap;
    }

    .table tbody td {
        padding: 15px 13px;
        color: #334155;
        font-size: 14px;
    }

    .table tbody tr:hover {
        background: #f0f5ff;
    }

    .edit-btn {
        background: #e0ecff;
        color: #1e40af;
        border: none;
        padding: 7px 14px;
        border-radius: 6px;
        text-decoration: none;
        font-weight: 600;
    }

    .edit-btn:hover {
        background: #1e40af;
        color: white;
    }

    .delete-btn {
        background: #fee2e2;
        color: #dc2626;
        border: none;
        padding: 7px 14px;
        border-radius: 6px;
        text-decoration: none;
        font-weight: 600;
    }

    .delete-btn:hover {
        background: #dc2626;
        color: white;
    }

    .empty-message {
        text-align: center;
        color: #64748b;
        padding: 30px;
    }

    @media(max-width: 768px) {
        .navbar {
            padding: 15px 20px;
        }

        .dashboard-header h1 {
            font-size: 23px;
        }

        .table-container {
            padding: 15px;
        }
    }
</style>

</head>

<body>

<!-- Navigation Bar -->
<nav class="navbar">
    <h2>Doctor Appointment Management</h2>
</nav>

<div class="dashboard-container">

    <!-- Dashboard Header -->
    <div class="dashboard-header">

        <div>
            <h1>Appointment Dashboard</h1>
            <p>Manage and monitor patient appointments.</p>
        </div>

        <a href="Appointment.jsp" class="new-btn">
            + New Appointment
        </a>

    </div>

    <!-- Appointment Table -->
    <div class="table-container">

        <table class="table table-bordered">

            <thead>
                <tr>
                    <th>Token ID</th>
                    <th>Patient Name</th>
                    <th>Age</th>
                    <th>Phone No.</th>
                    <th>Health Problem</th>
                    <th>Slot Timing</th>
                    <th>Edit</th>
                    <th>Delete</th>
                </tr>
            </thead>

            <tbody>

            <%
                ArrayList<AppointmentModel> displaydata =
                    (ArrayList<AppointmentModel>) request.getAttribute("display");

                if(displaydata != null && !displaydata.isEmpty()) {

                    for(AppointmentModel displaydatas : displaydata) {
            %>

                <tr>

                    <td><%= displaydatas.getTokenid() %></td>

                    <td><%= displaydatas.getPatientname() %></td>

                    <td><%= displaydatas.getAge() %></td>

                    <td><%= displaydatas.getPhone() %></td>

                    <td><%= displaydatas.getHealthproblem() %></td>

                    <td><%= displaydatas.getTimeslot() %></td>

                    <td>
                        <a class="edit-btn"
                           href="Update.jsp">
                           Edit
                        </a>
                    </td>

                    <td>
                        <a class="delete-btn"
                           href="Delete.jsp">
                           Delete
                        </a>
                    </td>

                </tr>

            <%
                    }
                } else {
            %>

                <tr>
                    <td colspan="8" class="empty-message">
                        No appointments available.
                    </td>
                </tr>

            <%
                }
            %>

            </tbody>

        </table>

    </div>

</div>

</body>
</html>
