package controller;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Adminmodel;
import service.AdminService;

@WebServlet("/AdminRegister")
public class AdminController extends HttpServlet{
	AdminService adminServer = new AdminService();
	@Override
	public void doPost(HttpServletRequest request,HttpServletResponse response) throws IOException {
		int id = Integer.valueOf(request.getParameter("id"));
		String name = request.getParameter("name");
		String role = request.getParameter("role");
		String password = request.getParameter("password");
		Adminmodel adminmodel= new Adminmodel(id, name, role, password);
		String Result=adminServer.insertTable(adminmodel);
		if(Result.equals("Staff Registration is Successfull")) {
			response.sendRedirect("Login.jsp");
		}else {
		response.setContentType("text/html");
		PrintWriter out = response.getWriter();
		out.println("<h1 style='color:Green'>"+Result+"</h1>");
		}
	}

}
