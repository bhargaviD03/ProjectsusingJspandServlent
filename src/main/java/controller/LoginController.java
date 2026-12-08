package controller;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Adminmodel;
import service.AdminService;

@WebServlet("/Login")
public class LoginController extends HttpServlet{
	AdminService server = new AdminService();
@Override
public void doPost(HttpServletRequest request,HttpServletResponse response) throws IOException {
	int Id=Integer.valueOf(request.getParameter("id"));
	String Password = request.getParameter("password");
	Adminmodel adminmodel= new Adminmodel();
	adminmodel.setId(Id);
	adminmodel.setPassword(Password);
	String output = server.LoginLogic(adminmodel);
	if(output.equals("Login Successful")) {
		response.sendRedirect(request.getContextPath() + "/DisplayAppointment");
	}else {
	response.setContentType("text/html");
	PrintWriter out = response.getWriter();
	out.println("<h1 style='color:blue'>"+output+"</h1>");
	}
}
}
