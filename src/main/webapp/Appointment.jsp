<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Doctor Appointment</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">
<style>
    body {
        background: linear-gradient(135deg, #e0f7fa, #e8eaf6);
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        font-family: Arial, sans-serif;
    }
    .appointment-card {
        width: 100%;
        max-width: 550px;
        background: white;
        padding: 35px;
        border-radius: 15px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.12);
    }
    .appointment-title {
        color: #087f8c;
        font-weight: 700;
        text-align: center;
        margin-bottom: 8px;
    }
    .subtitle {
        text-align: center;
        color: #777;
        margin-bottom: 25px;
    }
    .form-label {
        font-weight: 600;
        color: #333;
    }
    .form-control {
        padding: 11px;
        border-radius: 8px;
    }

    .form-control:focus {
        border-color: #087f8c;
        box-shadow: 0 0 5px rgba(8,127,140,0.3);
    }
    .btn-appointment {
        background: #087f8c;
        color: white;
        padding: 12px;
        border-radius: 8px;
        font-weight: 600;
        border: none;
        width: 100%;
    }
    .btn-appointment:hover {
        background: #05616b;
        color: white;
    }
</style>
</head>
<body>
<div class="container">
    <div class="appointment-card mx-auto">
        <h2 class="appointment-title">Book an Appointment</h2>
        <p class="subtitle">Please fill in your details below</p>
        <form method="post" action="Appointment">
        <div class="mb-3">
        <label class="form-label">Token ID</label>
		<input type="number" class="form-control" name="id" placeholder="Enter token ID" required>
        </div>

        <div class="mb-3">
        <label class="form-label">Patient Name</label>
        <input type="text" class="form-control" name="name" placeholder="Enter patient name" required>
    		</div>

  		<div class="mb-3">
         <label class="form-label">Age</label>
         <input type="number" class="form-control" name="age" min="1" max="100" placeholder="Enter age" required>
         </div>
            <div class="mb-3">
                <label class="form-label">Phone Number</label>
                <input type="tel" class="form-control" name="phone" pattern="[0-9]{10}" maxlength="10" placeholder="Enter 10-digit phone number" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Health Problem</label>
                <textarea class="form-control" name="problem" rows="3" placeholder="Describe your health problem" required></textarea>
            </div>
            <div class="mb-4">
                <label class="form-label">Appointment Date and Time</label>
                <input type="datetime-local" class="form-control" name="slot" required>
            </div>
            <button type="submit" class="btn btn-appointment">
                Confirm Appointment
            </button>
            <button class="btn btn-appointment">
            <a href="Update.jsp"> Edit</a>
            </button>
        </form>
    </div>
</div>
</body>
</html>
