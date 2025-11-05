package in.pentagonspace.studentapp.test;

import java.util.Scanner;

import in.pentagonspace.studentapp.dao.studentDAO;
import in.pentagonspace.studentapp.dao.studentDAOImp;
import in.pentagonspace.studentapp.dto.student;

public class Password {
public static void forgotPassword() {
	student s=new student();
	Scanner sc=new Scanner(System.in);
	System.out.println("Enter phone Number:");
	Long phoneNo=sc.nextLong();
	System.out.println("Enter mail:");
	String mail=sc.next();
	studentDAO sdao=new studentDAOImp();
	s=sdao.getStudent(phoneNo, mail);
	System.out.println("Enter new password:");
	String password=sc.next();
	System.out.println("confirm new password");
	String confirmPassword=sc.next();
	if(password.equals(confirmPassword)) {
		s.setPassword(confirmPassword);
	}
	boolean res=sdao.updateStudent(s);
	if(res) {
		System.out.println("password updated");
	}else {
		System.out.println("Try again");
	}

}
}
