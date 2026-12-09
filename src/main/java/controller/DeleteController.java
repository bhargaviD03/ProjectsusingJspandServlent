package controller;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.AppointmentModel;
import service.Patientserver;
@WebServlet("/Delete")
public class DeleteController extends HttpServlet{
	Patientserver server = new Patientserver();
	@Override
	public void doPost(HttpServletRequest request,HttpServletResponse response) throws IOException {
		 int id = Integer.parseInt(request.getParameter("id"));
		
		 AppointmentModel appoint= new AppointmentModel();
		 appoint.setTokenid(id);
		
			String res=server.deletetable(appoint);
			response.setContentType("text/html");
			PrintWriter out = response.getWriter();
			out.println("<h1 style='color:blue'>"+res+"</h1>");
	}

}
