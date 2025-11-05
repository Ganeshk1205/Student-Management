package in.pentagonspace.studentapp.ui;

import java.io.IOException;

import in.pentagonspace.studentapp.dao.studentDAO;
import in.pentagonspace.studentapp.dao.studentDAOImp;
import in.pentagonspace.studentapp.dto.student;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/login")
public class LogIn extends HttpServlet {
	protected void doPost(HttpServletRequest req,HttpServletResponse resp) throws ServletException, IOException {
		String mail=req.getParameter("mail");
		String password=req.getParameter("password");
		studentDAO sdao=new studentDAOImp();
		student s=new student();
		s=sdao.getStudent(mail, password);
		if(s!=null) {
			HttpSession session=req.getSession();
			session.setAttribute("student",s);
			if(s.getId()==1) {
			req.setAttribute("success", "Login successful");
			RequestDispatcher rd=req.getRequestDispatcher("Admin.jsp");
			rd.forward(req, resp);
			}
			else {
				req.setAttribute("message", "Login successful");
				RequestDispatcher rd=req.getRequestDispatcher("DashBoard.jsp");
				rd.forward(req, resp);
			}
		}
		else {
			req.setAttribute("Failure", "LogIn failed ...Try again");
			RequestDispatcher rd=req.getRequestDispatcher("LogIn.jsp");
			rd.forward(req, resp);
		}
		
	}

}
