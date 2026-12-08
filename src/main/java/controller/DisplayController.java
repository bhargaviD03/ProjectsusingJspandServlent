package controller;

import java.io.IOException;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.AppointmentModel;
import service.Patientserver;

@WebServlet("/DisplayAppointment")

public class DisplayController extends HttpServlet {
	Patientserver server = new Patientserver();
	@Override
	public void doGet(HttpServletRequest request,HttpServletResponse response) throws ServletException, IOException {
		ArrayList<AppointmentModel> display =server.DisplayAllDetails();
		request.setAttribute("display",display);
		request.getRequestDispatcher("DisplayAppointment.jsp").forward(request,response);
	}
}
