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

@WebServlet("/AddCourse")
public class AddCourse extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String info = req.getParameter("info");
        String monthStr = req.getParameter("duration");
        String feeStr = req.getParameter("fee");

        try {
          
            int month = Integer.parseInt(monthStr);
            double fee = Double.parseDouble(feeStr);

            Courses c = new Courses();
            c.setCourseName(name);
            c.setCourseInfo(info);
            c.setMonth(month);
            c.setFees(fee);

            
            coursesDAO cdao = new courseDAOImp();
            boolean res = cdao.insertCourses(c);

            if (res) {
                req.setAttribute("success", "Course added successfully!");
                RequestDispatcher rd = req.getRequestDispatcher("AddCourse.jsp");
                rd.forward(req, resp);
            } else {
                req.setAttribute("failure", "Failed to add course. Try again.");
                RequestDispatcher rd = req.getRequestDispatcher("AddCourse.jsp");
                rd.forward(req, resp);
            }
           

        } catch (NumberFormatException e) {
           
            req.setAttribute("failure", " ");
            RequestDispatcher rd = req.getRequestDispatcher("AddCourse.jsp");
            rd.forward(req, resp);
        }
    }
}
