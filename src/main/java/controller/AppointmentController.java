package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDateTime;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.AppointmentModel;
import service.AdminService;
import service.Patientserver;

@WebServlet("/Appointment")
public class AppointmentController extends HttpServlet {
	Patientserver server = new Patientserver();
@Override
public void doPost(HttpServletRequest request,HttpServletResponse response) throws IOException {
	int Id = Integer.valueOf(request.getParameter("id"));
	String Name = request.getParameter("name");
	byte Age = Byte.valueOf(request.getParameter("age"));
	long phone = Long.valueOf(request.getParameter("phone"));
	String Problem= request.getParameter("problem");
	LocalDateTime Slot = LocalDateTime.parse(request.getParameter("slot"));
	AppointmentModel appoint = new AppointmentModel(Id,Name,Age,phone,Problem,Slot);
	String confirm = server.tokenLogic(appoint);
	if (confirm.equals("Appointment of " + appoint.getPatientname()
		    + " confirmed at " + appoint.getTimeslot())) {
		    response.sendRedirect("DisplayAppointment");
	}else {
	response.setContentType("text/html");
	PrintWriter out = response.getWriter();
	out.println("<h1 style='color:Blue'>"+confirm+"</h1>");
	}
}

}
