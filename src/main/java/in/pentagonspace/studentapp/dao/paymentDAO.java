package in.pentagonspace.studentapp.dao;

import java.util.ArrayList;

import in.pentagonspace.studentapp.dto.Payment;

public interface paymentDAO {
public boolean insertPayment(Payment p);
public boolean updatePayment(Payment p);
public boolean deletePayment(int paymentId);
public Payment getPayment(int paymentId);
public ArrayList<Payment> getPaymentByStudentId(int studentId);
public ArrayList<Payment> getPayment();

}
