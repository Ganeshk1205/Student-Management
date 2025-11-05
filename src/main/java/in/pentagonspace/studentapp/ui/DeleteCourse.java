package in.pentagonspace.studentapp.ui;

import java.io.IOException;

import in.pentagonspace.studentapp.dao.courseDAOImp;
import in.pentagonspace.studentapp.dao.coursesDAO;
import in.pentagonspace.studentapp.dto.Courses;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/DeleteCourse")
public class DeleteCourse extends HttpServlet {
protected void doPost(HttpServletRequest req,HttpServletResponse resp) throws ServletException, IOException {
	String cid=req.getParameter("id");
	if(cid!=null) {
		int id=Integer.parseInt(cid);
		coursesDAO cdao=new courseDAOImp();
		Courses c=cdao.getCourse(id);
		boolean res=cdao.deleteCourses(c);
		if(res) {
			req.setAttribute("success", "Course Deleted Successfully");
			RequestDispatcher rd=req.getRequestDispatcher("UpdateDeleteCourse.jsp");
			rd.forward(req, resp);
		}else {
			req.setAttribute("failure", "Course Deletion Failed...Try again");
			RequestDispatcher rd=req.getRequestDispatcher("UpdateDeleteCourse.jsp");
			rd.forward(req, resp);
		}
	}else {
		req.setAttribute("failure", "");
	}
}
}
