package in.pentagonspace.studentapp.admin;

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
import in.pentagonspace.studentapp.test.courseInformation;

public class Admin {
public static void admin() {
	System.out.println("welcome to the admin panel");
	ArrayList<student> students=new ArrayList<>();
	ArrayList<Payment> payments=new ArrayList<>();
	Scanner sc=new Scanner(System.in);
	int choice=0;
	studentDAO sdao=new studentDAOImp();
	paymentDAO pdao=new paymentDAOImp();
	
	do {
		System.out.println("1.View all Users");
		System.out.println("2.Delete User");
		System.out.println("3.Add Course");
		System.out.println("4.Update course");
		System.out.println("5.Delete Course");
		System.out.println("6.view Payments");
		System.out.println("7.Accept payments");
		System.out.println("8.Exit");
		System.out.println("Choose option : ");
		choice=sc.nextInt();
		switch(choice) {
		case 1:students=sdao.getStudent();
		for(student st:students) {
			System.out.println(st);
		}
		break;
		case 2:System.out.println("Enter id of the student to delete:");
			boolean res=sdao.deleteStudent(sc.nextInt());
			if(res) {
				System.out.println("student deleted successfully");
			}else {
				System.out.println("Deletion failed");
			}
		break;
		case 3:Courses c=new Courses();
			System.out.println("Enter name of the course:");
			sc.nextLine();
			c.setCourseName(sc.nextLine());
			System.out.println("Enter information of the course:");
			c.setCourseInfo(sc.nextLine());
			System.out.println("Enter duration of course:");
			c.setMonth(sc.nextInt());
			System.out.println("Enter the cost of course:");
			c.setFees(sc.nextDouble());
			coursesDAO cdao=new courseDAOImp();
			boolean result=cdao.insertCourses(c);
			if(result) {
				System.out.println("Course Inserted");
			}else {
				System.out.println("Failed to Insert course.Try again");
			}
		break;
		case 4:courseInformation.updateCourse();
		break;
		case 5:courseInformation.deleteCourse();
		break;
		case 6:payments=pdao.getPayment();
		       for(Payment p:payments) {
		    	   System.out.println(p);
		       }
		break;
		case 7:payments=pdao.getPayment();
		for(Payment p:payments) {
			System.out.println(p);
		}
		System.out.println("Enter the payment id to be updated:");
		Payment p=pdao.getPayment(sc.nextInt());
		System.out.println("1.Approve");
		System.out.println("2.Decline");
		int i=sc.nextInt();
		if(i==1) {
			p.setStatus("Successful");
		}else if(i==2) {
			p.setStatus("Failed");
		}
		else {
			System.out.println("Invalid response");
		}
		boolean results=pdao.updatePayment(p);
		if(results) {
			System.out.println("payment status updated");
		}else {
			System.out.println("Failed to update the payment status");
		}
		break;
		case 8:System.out.println("Admin account LoggedOut");
		break;
		default:System.out.println("Enter valid options");
		}
	}
	while(choice!=8);
	
}
}

