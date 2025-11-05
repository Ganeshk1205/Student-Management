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
@WebServlet("/updateprofile")
public class UpdateProfile extends HttpServlet{
protected void doPost(HttpServletRequest req,HttpServletResponse resp) throws ServletException, IOException {
	HttpSession session1 = req.getSession(false);
	student stu=(student)session1.getAttribute("student");
	
	String name=req.getParameter("name");
	String phone=req.getParameter("phone");
	String mail=req.getParameter("mail");
	long number=Long.parseLong(phone);

	studentDAO sdao=new studentDAOImp();
	stu.setName(name);
	stu.setMail(mail);
	stu.setPhone(number);

	boolean res=sdao.updateStudent(stu);
	if(res) {
		req.setAttribute("success","profile Updated successfully");
		RequestDispatcher rd=req.getRequestDispatcher("ViewProfile.jsp");
		rd.forward(req, resp);
	}
	else {
		req.setAttribute("failure","profile Updation failed...Try again");
		RequestDispatcher rd=req.getRequestDispatcher("ViewProfile.jsp");
		rd.forward(req, resp);
	}
	
}
}
