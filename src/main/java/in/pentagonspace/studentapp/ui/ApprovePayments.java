package in.pentagonspace.studentapp.ui;

import java.io.IOException;

import in.pentagonspace.studentapp.dao.paymentDAO;
import in.pentagonspace.studentapp.dao.paymentDAOImp;
import in.pentagonspace.studentapp.dto.Payment;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ApprovePayment")
public class ApprovePayments extends HttpServlet {

    private paymentDAO pdao = new paymentDAOImp();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String sid = req.getParameter("id");

        if (sid != null && !sid.trim().isEmpty()) {
            try {
                int id = Integer.parseInt(sid);
                Payment p=pdao.getPayment(id);
                p.setStatus("SUCCESSFUL");
                boolean res = pdao.updatePayment(p);

                if (res) {
                    req.setAttribute("success", "Payment accepted successfully!");
                    RequestDispatcher rd = req.getRequestDispatcher("Admin.jsp");
                    rd.forward(req, resp);
                } else {
                    req.setAttribute("failure", "Failed to update payment status.");
                    RequestDispatcher rd = req.getRequestDispatcher("Admin.jsp");
                    rd.forward(req, resp);
                }

                

            } catch (NumberFormatException e) {
                req.setAttribute("failure", "Invalid payment ID format!");
                RequestDispatcher rd = req.getRequestDispatcher("Admin.jsp");
                rd.forward(req, resp);
            }

        } else {
            req.setAttribute("failure", "Payment ID missing!");
            RequestDispatcher rd = req.getRequestDispatcher("Admin.jsp");
            rd.forward(req, resp);
        }
    }
}
