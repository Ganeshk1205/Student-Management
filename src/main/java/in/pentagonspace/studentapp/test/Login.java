package in.pentagonspace.studentapp.test;

import java.util.Scanner;

import in.pentagonspace.studentapp.admin.Admin;
import in.pentagonspace.studentapp.dao.studentDAO;
import in.pentagonspace.studentapp.dao.studentDAOImp;
import in.pentagonspace.studentapp.dto.student;

public class Login {
public static void logIn() {
	student s=new student();
	Scanner sc=new Scanner(System.in);
	System.out.println("Enter userName/mail:");
	String mail=sc.next();
	System.out.println("Enter password");
	String password=sc.next();
	studentDAO sdao=new studentDAOImp();
	s=sdao.getStudent(mail,password);
	if(s!=null) {
		System.out.println("Login successful");
		if(s.getId()==1) {
			Admin.admin();
		}
		else {
			App.options(s);
		}
	}
	else {
		System.out.println(" wrong username or password");
	}
}
}
