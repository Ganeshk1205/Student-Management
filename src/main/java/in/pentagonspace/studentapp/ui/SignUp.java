package in.pentagonspace.studentapp.ui;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import in.pentagonspace.studentapp.dao.studentDAO;
import in.pentagonspace.studentapp.dao.studentDAOImp;
import in.pentagonspace.studentapp.dto.student;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/signup")
public class SignUp extends HttpServlet{

protected void doPost(HttpServletRequest req,HttpServletResponse resp) throws IOException, ServletException {
	PrintWriter out=resp.getWriter();
	String name=req.getParameter("name");
	long phone=Long.parseLong(req.getParameter("phone"));
	String mail=req.getParameter("mail");
	String password=req.getParameter("password");
	String Cpassword=req.getParameter("Cpassword");
	student s=new student();
	s.setName(name);
	s.setMail(mail);
	s.setPhone(phone);
	if(password.equals(Cpassword)) {
		s.setPassword(Cpassword);		
		studentDAO sdao=new studentDAOImp();
		boolean res=sdao.insertStudent(s);
		if(res) {
		req.setAttribute("success","SignUp successful,Login into your account...");
		RequestDispatcher rd=req.getRequestDispatcher("LogIn.jsp");
		rd.forward(req, resp);
		}
		else {
			req.setAttribute("failure","Failed to signup,Try again...");
			RequestDispatcher rd=req.getRequestDispatcher("SignUp.jsp");
			rd.forward(req, resp);
		}
	}else {
		out.println("password's mismatch");
	}
}
}
