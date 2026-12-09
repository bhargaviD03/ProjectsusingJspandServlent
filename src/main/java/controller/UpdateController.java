package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDateTime;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.AppointmentModel;
import service.Patientserver;

@WebServlet("/Update")
public class UpdateController extends HttpServlet {
	Patientserver server = new Patientserver();
	@Override
	public void doPost(HttpServletRequest request,HttpServletResponse response) throws IOException {
		String Name = request.getParameter("name");
		byte Age = Byte.valueOf(request.getParameter("age"));
		long phone = Long.valueOf(request.getParameter("phone"));
		String Problem= request.getParameter("problem");
		LocalDateTime Slot = LocalDateTime.parse(request.getParameter("slot"));
		int Id = Integer.valueOf(request.getParameter("id"));
		
		AppointmentModel appoint = new AppointmentModel();
		appoint.setPatientname(Name);
		appoint.setAge(Age);
		appoint.setPhone(phone);
		appoint.setHealthproblem(Problem);
		appoint.setTimeslot(Slot);
		appoint.setTokenid(Id);
		String Update = server.updateDetails(appoint);
		
		if(Update.equals("Appointment details updated successfully!")) {
			response.sendRedirect("DisplayAppointment");
		}else {
		response.setContentType("text/html");
		PrintWriter out = response.getWriter();
		out.println("<h1 style='color:blue'>"+Update+"</h1>");
		}
	}
}

