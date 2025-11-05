package in.pentagonspace.studentapp.ui;

import java.io.IOException;
import java.util.ArrayList;

import in.pentagonspace.studentapp.dao.studentDAO;
import in.pentagonspace.studentapp.dao.studentDAOImp;
import in.pentagonspace.studentapp.dto.student;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteUser")
public class DeleteUser extends HttpServlet {

    private studentDAO sdao = new studentDAOImp();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        ArrayList<student> students = sdao.getStudent();
        req.setAttribute("students", students);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String sid = req.getParameter("id");

        if (sid != null && !sid.trim().isEmpty()) {
           
                int id = Integer.parseInt(sid);
                boolean res = sdao.deleteStudent(id);
                if (res) {
                    req.setAttribute("deleted", "Deleted Successfully");
                RequestDispatcher rd=req.getRequestDispatcher("DeleteUser.jsp");
                rd.forward(req, resp);
                }
                else {
                    req.setAttribute("NotDeleted", "Deletion Failed...Try Again");
                    RequestDispatcher rd=req.getRequestDispatcher("DeleteUser.jsp");
                    rd.forward(req, resp);
                }
        } else {
            req.setAttribute("NotDeleted", "Invalid ID! Cannot delete.");
            RequestDispatcher rd=req.getRequestDispatcher("DeleteUser.jsp");
            rd.forward(req, resp);
        }
    }
}

