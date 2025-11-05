package in.pentagonspace.studentapp.ui;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/LogOut")
public class LogOut extends HttpServlet {
protected void doGet(HttpServletRequest req,HttpServletResponse resp) throws ServletException, IOException {
	HttpSession s=req.getSession();
	if(s!=null) {
		s.invalidate();
		req.setAttribute("success", "Logged out Successfully");
		RequestDispatcher rd=req.getRequestDispatcher("LogIn.jsp");
		rd.forward(req,resp);
	}
	else {
		req.setAttribute("error","LoggedOut successfully");
		RequestDispatcher rd=req.getRequestDispatcher("LogIn.jsp");
		rd.forward(req,resp);
	}
}
}
