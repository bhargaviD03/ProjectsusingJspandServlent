<%@page import="model.AppointmentModel"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<div class="Container">
            <button class="btn btn-appointment">
            <a class= "btn border border-warning" href="Appointment.jsp">New Appointment</a>
            </button>

<table class="table border border-primary table-bordered">
<tr>
<th>Token Id</th>
<th>Patient Name</th>
<th>Age</th>
<th>Phone No.</th>
<th>Health Problem</th>
<th>Slot Timing</th>
</tr>
<%ArrayList<AppointmentModel>  displaydata=(ArrayList<AppointmentModel>) request.getAttribute("display");%>
<%for(AppointmentModel displaydatas:displaydata) {%>
<tr>
<td><%=displaydatas.getTokenid() %></td>
<td><%=displaydatas.getPatientname() %></td>
<td><%=displaydatas.getAge() %></td>
<td><%=displaydatas.getPhone() %></td>
<td><%=displaydatas.getHealthproblem() %></td>
<td><%=displaydatas.getTimeslot() %></td>
</tr>
<%}%>
</table>
</div>
<a class= "btn border border-warning" href="Update.jsp">Edit</a>

</body>
</html>
