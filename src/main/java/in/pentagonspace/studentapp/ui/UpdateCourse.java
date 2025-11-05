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

@WebServlet("/UpdateCourse")
public class UpdateCourse extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

      
        String sid = req.getParameter("id");
        String name = req.getParameter("name");
        String info = req.getParameter("info");
        String month = req.getParameter("month");
        String fee = req.getParameter("fee");

        try {
            int id = Integer.parseInt(sid);
            int duration = Integer.parseInt(month);
            double fees = Double.parseDouble(fee);

          
            Courses c = new Courses();
            c.setCourseId(id);
            c.setCourseName(name);
            c.setCourseInfo(info);
            c.setMonth(duration);
            c.setFees(fees);

            
            coursesDAO cdao = new courseDAOImp();
            boolean res = cdao.updateCourses(c);

            if (res) {
                req.setAttribute("success", "Updated course successfully");
                RequestDispatcher rd = req.getRequestDispatcher("UpdateCourse.jsp");
                rd.forward(req, resp);
                
            } else {
                req.setAttribute("failure", "Failed to update the course. Try again.");
                RequestDispatcher rd = req.getRequestDispatcher("UpdateCourse.jsp");
                rd.forward(req, resp);
            }

        } catch (NumberFormatException e) {
            req.setAttribute("failure", " ");
        }

       
       
    }
}
