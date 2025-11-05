package in.pentagonspace.studentapp.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import in.pentagonspace.studentapp.connection.connector;
import in.pentagonspace.studentapp.dto.Payment;

public class paymentDAOImp  implements paymentDAO{
private Connection con;
public paymentDAOImp() {
	this.con=connector.requestConnection();
}
	@Override
	public boolean insertPayment(Payment p) {
		String query="INSERT INTO PAYMENT VALUES(0,?,?,?,?,'PENDING',?,sysdate())";
				 int i=0;
				 try {
				 PreparedStatement ps=con.prepareStatement(query); 
				 ps.setInt(1,p.getStudentId());
				 ps.setInt(2,p.getCourseId());
				 ps.setLong(3,p.getTransactionId());
				 ps.setString(4,p.getMethod());
				 ps.setString(5,p.getPath());
				 i=ps.executeUpdate();
				 } catch (SQLException e) {
				 // TODO Auto-generated catch block
				 e.printStackTrace();
				 }
				 if(i>0) {
				 return true;
				 }
				 else {
				 return false;
				 } 
	}

	@Override
	public boolean updatePayment(Payment p) {
		String query="UPDATE PAYMENT SET STUDENT_ID=?,COURSE_ID=?,METHOD=?,STATUS=? WHERE PAYMENT_ID=?"; 
		int i=0;
				 try {
				 PreparedStatement ps=con.prepareStatement(query); 
				 ps.setInt(1,p.getStudentId());
				 ps.setInt(2,p.getCourseId());
				 ps.setString(3,p.getMethod());
				 ps.setString(4,p.getStatus());
				 ps.setInt(5,p.getPaymentId());
				 i=ps.executeUpdate();
				 } catch (SQLException e) {
				 // TODO Auto-generated catch block
				 e.printStackTrace();
				 }
		 if(i>0) {
			return true;
		}
		else {
		   return false;
	 }
	}
	@Override
	public boolean deletePayment(int paymentId) {
		String query="DELETE FROM PAYMENT WHERE PAYMENT_ID=?"; 
		int i=0;
		 try {
		 PreparedStatement ps=con.prepareStatement(query);
		 ps.setInt(1,paymentId);
		 i=ps.executeUpdate();
		 } catch (SQLException e) {
		 // TODO Auto-generated catch block
		 e.printStackTrace();
		 }
		 if(i>0) {
		 return true;
		 }
		 else {
		 return false;
		 } 
	}

	@Override
	public Payment getPayment(int id) {
		String query="select * from payment where payment_Id=?";
		Payment p=null;
		try {
			PreparedStatement ps=con.prepareStatement(query);
			ps.setInt(1,id);
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				p=new Payment();
				p.setPaymentId(rs.getInt(1));
				p.setStudentId(rs.getInt(2));
				p.setCourseId(rs.getInt(3));
				p.setTransactionId(rs.getLong(4));
				p.setMethod(rs.getString(5));
				p.setStatus(rs.getString(6));
				p.setPath(rs.getString(7));
				p.setDate(rs.getString(8));
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return p;
	}

	@Override
	public ArrayList<Payment> getPaymentByStudentId(int studentId) {
		ArrayList<Payment> payments=new ArrayList<>();
		 Payment p=null;
		 String query="SELECT * FROM PAYMENT WHERE STUDENT_ID=?";  try {
		 PreparedStatement ps=con.prepareStatement(query);  ps.setInt(1,studentId);
		 ResultSet rs=ps.executeQuery();
		 while(rs.next()) {
		 p=new Payment();
		 p.setPaymentId(rs.getInt("payment_Id"));  p.setStudentId(rs.getInt("student_Id"));  p.setCourseId(rs.getInt("Course_Id"));
		 p.setTransactionId(rs.getLong("transaction_Id"));  p.setMethod(rs.getString("method"));
		 p.setStatus(rs.getString("status"));
		 p.setPath(rs.getString("path"));
		 p.setDate(rs.getString("date"));
		 payments.add(p);
		 } 
		 } catch (SQLException e) {
			 // TODO Auto-generated catch block
			 e.printStackTrace();
			 }

			 return payments; 
		
	}

	@Override
	public ArrayList<Payment> getPayment() {
		String query="Select * from payment";
		ArrayList<Payment> payments=new ArrayList<>();
		Payment p=null;
		try {
			PreparedStatement ps=con.prepareStatement(query);
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				p=new Payment();
				p.setPaymentId(rs.getInt(1));
				p.setStudentId(rs.getInt(2));
				p.setCourseId(rs.getInt(3));
				p.setTransactionId(rs.getLong(4));
				p.setMethod(rs.getString(5));
				p.setStatus(rs.getString(6));
				p.setPath(rs.getString(7));
				p.setDate(rs.getString(8));
				payments.add(p);
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return payments;
	}

}
