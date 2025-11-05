package in.pentagonspace.studentapp.ui;

import java.io.IOException;

import in.pentagonspace.studentapp.dao.paymentDAO;
import in.pentagonspace.studentapp.dao.paymentDAOImp;
import in.pentagonspace.studentapp.dao.studentDAO;
import in.pentagonspace.studentapp.dao.studentDAOImp;
import in.pentagonspace.studentapp.dto.Payment;
import in.pentagonspace.studentapp.dto.student;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/EnrollCourse")
public class EnrollCourse extends HttpServlet {
protected void doPost(HttpServletRequest req,HttpServletResponse resp) throws ServletException, IOException {
	HttpSession s=req.getSession(false);
	student stu=(student)s.getAttribute("student");
	String sid=req.getParameter("id");
	String method=req.getParameter("method");
	Payment p=new Payment();
	paymentDAO pdao=new paymentDAOImp();
	int id=Integer.parseInt(sid);
	p.setCourseId(id);
	p.setMethod(method);
	p.setPath("N/A");
	p.setStudentId(stu.getId());
	p.setTransactionId(Transaction.generateID());
	boolean res=pdao.insertPayment(p);
	if(res) {
		req.setAttribute("success","course enrolled");
		RequestDispatcher rd=req.getRequestDispatcher("EnrollCourse.jsp");
		rd.forward(req, resp);
		
	}else {
		req.setAttribute("failure","failed to opt course");
		RequestDispatcher rd=req.getRequestDispatcher("EnrollCourse.jsp");
		rd.forward(req, resp);
	}
}

}
