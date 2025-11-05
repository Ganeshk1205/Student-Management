package in.pentagonspace.studentapp.test;

import java.util.Scanner;

public class Test {
public static void main(String[] args) {
	int choice=0;
	Scanner sc=new Scanner(System.in);
	System.out.println("---STUDENT APPLICATION-----");
	do {
		System.out.println("1.SIGNUP");
		System.out.println("2.LOGIN");
		System.out.println("3.FORGOT PASSWORD");
		System.out.println("4.EXIT");
		choice=sc.nextInt();
		switch(choice) {
		case 1:SignUp.signUp();
			break;
		case 2:Login.logIn();
			break;
		case 3:Password.forgotPassword();
			break;
		case 4:System.out.println("Application Teminated");
		break;
		default:System.out.println("Invalid choice");
		}
	}while(choice!=4);

}
}
