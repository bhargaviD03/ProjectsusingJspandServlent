
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Appointment</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>
    body {
        background: #f1f5fb;
        font-family: 'Segoe UI', sans-serif;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .delete-container {
        background: white;
        padding: 40px;
        width: 90%;
        max-width: 450px;
        text-align: center;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.1);
    }

    h2 {
        color: #172554;
        font-weight: 700;
        margin-bottom: 15px;
    }

    p {
        color: #64748b;
        margin-bottom: 25px;
    }
    input{
    	margin:10px;
    	color: black;
        padding: 12px 25px;
        border-radius: 8px;
        font-weight: 600;
    }
       a{
       margin:20px;
        background: #000;
        color: white;
        padding: 12px 25px;
        border-radius: 8px;
        font-weight: 600;
    }
    .delete-btn {
        background: #dc2626;
        color: white;
        border: none;
        padding: 12px 25px;
        border-radius: 8px;
        font-weight: 600;
    }

</style>
</head>

<body>
<a href="DisplayAppointment">Back</a>

<div class="delete-container">
    <h2>Delete Appointment</h2>

    <p>Are you sure you want to delete this appointment?</p>

    <form action="Delete" method="post">

        <input type="number" placeholder="Enter token number" name="id"/>

        <button type="submit" class="delete-btn">
            Delete Appointment
        </button>


    </form>

</div>

</body>
</html>
