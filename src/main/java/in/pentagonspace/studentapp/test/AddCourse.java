package in.pentagonspace.studentapp.test;

import java.util.Scanner;

import in.pentagonspace.studentapp.dao.paymentDAO;
import in.pentagonspace.studentapp.dao.paymentDAOImp;
import in.pentagonspace.studentapp.dto.Courses;
import in.pentagonspace.studentapp.dto.Payment;
import in.pentagonspace.studentapp.dto.student;

public class AddCourse {

	public static void addCourse(student s) {
		Scanner sc=new Scanner(System.in);
		paymentDAO pdao=new paymentDAOImp();
		Courses c=courseInformation.courseInfo();
		boolean res=false;
		if(c!=null) {
			System.out.println("Bill amount is :"+c.getFees()+"/-");
			Payment p=new Payment();
			p.setCourseId(c.getCourseId());
			p.setStudentId(s.getId());
			p.setTransactionId(TransactionID.generateID());
			System.out.println("Enter the Payment mode:");
			System.out.println("1. Cash");
			System.out.println("2. UPI");
		    System.out.println("3. credit_card");
		    System.out.println("4. Debit_Card"); 
		    int payment=0;
		    payment=sc.nextInt();
		    switch(payment) {
		    case 1:p.setMethod("CASH");
		    break;
		    case 2:p.setMethod("UPI");
		    break;
		    case 3:p.setMethod("CREDIT_CARD");
		    break;
		    case 4:p.setMethod("DEBIT_CARD");
		    break;
		    }
		    p.setPath("NA");
		    res=pdao.insertPayment(p);
		    if(res) {
		    	System.out.println("payment successful ..courses added to your list");
		    }else {
		    	System.out.println("payment failed");
		    }
			
		}else {
			System.out.println("failed to opt course");
		}
	}

}
