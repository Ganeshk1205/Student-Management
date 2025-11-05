package in.pentagonspace.studentapp.ui;

import java.io.IOException;
import java.io.PrintWriter;

import in.pentagonspace.studentapp.dao.studentDAO;
import in.pentagonspace.studentapp.dao.studentDAOImp;
import in.pentagonspace.studentapp.dto.student;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/password")
public class Password  extends HttpServlet{
	protected void doPost(HttpServletRequest  req,HttpServletResponse resp) throws IOException, ServletException {
		
		student s=new student();
		studentDAO sdao= new studentDAOImp();
		long phone=Long.parseLong(req.getParameter("phone"));
		String mail=req.getParameter("mail");
		s=sdao.getStudent(phone, mail);
		String password=req.getParameter("password");
		String Cpassword=req.getParameter("CPassword");
		
		if(password.equals(Cpassword)) {
			s.setPassword(Cpassword);
			boolean res=sdao.updateStudent(s);
			if(res) {
				req.setAttribute("reset","Reset Password Successfully...Try Login");
				RequestDispatcher rd=req.getRequestDispatcher("LogIn.jsp");
				rd.forward(req, resp);
			}
			else {
				req.setAttribute("failure","Reset Password failed...Try again");
				RequestDispatcher rd=req.getRequestDispatcher("PassWord.jsp");
				rd.forward(req, resp);
			}
		}else {
			req.setAttribute("mismatch","password mismatch...Try Login");
			RequestDispatcher rd=req.getRequestDispatcher("PassWord.jsp");
			rd.forward(req, resp);
		}
	}
}
