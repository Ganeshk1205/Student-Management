package in.pentagonspace.studentapp.test;

import java.util.Scanner;

import in.pentagonspace.studentapp.dao.studentDAO;
import in.pentagonspace.studentapp.dao.studentDAOImp;
import in.pentagonspace.studentapp.dto.student;

public class SignUp {
public static void signUp() {
	student s=new student();
	Scanner sc=new Scanner(System.in);
	System.out.println("Enter name:");
	s.setName(sc.next());
	System.out.println("Enter phoneNo");
	s.setPhone(sc.nextLong());
	System.out.println("Enter mail");
	s.setMail(sc.next());
	System.out.println("Enter password");
	String password=sc.next();
	System.out.println("Confirm Password");
	String confirmPassword=sc.next();
	if(password.equals(confirmPassword)) {
		s.setPassword(confirmPassword);
		studentDAO sdao=new studentDAOImp();
		boolean result=sdao.insertStudent(s);
		if(result) {
			System.out.println("Data saved successfully");
		}
		else {
			System.out.println("Failed to save the data.Try again");
		}
	}
	else {
		System.out.println("password mismtach");
	}

}
}
