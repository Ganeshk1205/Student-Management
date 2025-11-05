package in.pentagonspace.studentapp.test;

import java.util.ArrayList;
import java.util.Scanner;


import in.pentagonspace.studentapp.dao.courseDAOImp;
import in.pentagonspace.studentapp.dao.coursesDAO;
import in.pentagonspace.studentapp.dao.paymentDAO;
import in.pentagonspace.studentapp.dao.paymentDAOImp;
import in.pentagonspace.studentapp.dao.studentDAO;
import in.pentagonspace.studentapp.dao.studentDAOImp;
import in.pentagonspace.studentapp.dto.Courses;
import in.pentagonspace.studentapp.dto.Payment;
import in.pentagonspace.studentapp.dto.student;

public class App {

	
	public static void options(student s) {
		studentDAO sdao=new studentDAOImp();
		coursesDAO cdao=new courseDAOImp();
		paymentDAO pdao=new paymentDAOImp();
		System.out.println("Welcome "+s.getName());
		Scanner sc=new Scanner(System.in);
		int choice=0;
		do {
			ArrayList<Payment> payments=pdao.getPaymentByStudentId(s.getId());
			if (payments == null) {
			    payments = new ArrayList<>();   // avoid null
			}
			System.out.println("1.View Purchase History");
			System.out.println("2.Add Course");
			System.out.println("3.View Account");
			System.out.println("4.Update Account");
			System.out.println("5.View Payments and Status");
			System.out.println("6.Exit");
			
			
			System.out.println("Choose Option");
			choice=sc.nextInt();	 
			
			switch(choice) {
			case 1:if(payments==null || payments.isEmpty()) {
				System.out.println("No courses found");
			}
			else {
				for(Payment p:payments)
				{
				Courses c=cdao.getCourse(p.getCourseId());
				if(p.getStatus().equalsIgnoreCase("PENDING")) {
					System.out.println("Course name :"+c.getCourseName());
					System.out.println("Status :"+p.getStatus());
					System.out.println("course will be purchased once admin approves payment");
				}else {
					System.out.println(c);
				}
				}
			}
			break;
			case 2:AddCourse.addCourse(s);
			break;
			case 3:System.out.println(s);
			break;
         	case 4://Update.update(s);
         	break;
         	case 5:
         		for(Payment p:payments) {
         		System.out.println(p);
         	}
			}
		}while(choice!=6);
	}
}
