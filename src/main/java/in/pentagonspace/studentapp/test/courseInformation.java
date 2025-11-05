package in.pentagonspace.studentapp.test;

import java.util.ArrayList;
import java.util.Scanner;

import in.pentagonspace.studentapp.dao.courseDAOImp;
import in.pentagonspace.studentapp.dao.coursesDAO;
import in.pentagonspace.studentapp.dto.Courses;

public class courseInformation {
	
	static Scanner sc=new Scanner(System.in);
	static coursesDAO cdao=new courseDAOImp();
	static ArrayList<Courses> course=new ArrayList<Courses>();
	static Courses c=new Courses();
	
public static Courses courseInfo() {
	course=cdao.getCourse();
	for(Courses c:course) {
		System.out.println(c);
	}
	System.out.println("Enter course Id for further steps:");
	c=cdao.getCourse(sc.nextInt());
	sc.nextLine();
	return c;
}
public static void deleteCourse() {
	courseInfo();
	boolean res=cdao.deleteCourses(c);
	if (res) {	 
		System.out.println("Deleted Courses successfully");
		
	}else {
		System.out.println("Something went wrong..Try again");
	}
}
public static void updateCourse() {
	courseInfo();
	int choice=0;
	do {
		System.out.println("Enter the field to be updated:");
		System.out.println("1.Name of the course");
		System.out.println("2.Course Information");
		System.out.println("3. Course Duration");
		System.out.println("4.Course Fee");
		System.out.println("5.Exit");
		choice=sc.nextInt();
		sc.nextLine();
	switch(choice) {
	case 1:System.out.println("Enter new name of the course");
	c.setCourseName(sc.nextLine());
	break;
	case 2:System.out.println("Enter Details of the course");
	c.setCourseInfo(sc.nextLine());
	break;
	case 3:System.out.println("Enter new Duration of course");
	c.setMonth(sc.nextInt());
	sc.nextLine();
	break;
	case 4:System.out.println("Change new Fee for course");
	c.setFees(sc.nextDouble());
	sc.nextLine();
	break;
	case 5:System.out.println("Details Adding....");
	break;
	default:System.out.println("Enter valid values");
	}
	}while(choice!=5);
	boolean res=cdao.updateCourses(c);
	if(res) {
		System.out.println("Details Updated");
	}
	else {
		System.out.println("Failed to update ...Try again");
	}

}
}

