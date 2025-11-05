package in.pentagonspace.studentapp.dto;


public class Courses {
private int courseId;
private String courseName;
private String courseInfo;
private int month;
private double fees;
public int getCourseId() {
	return courseId;
}
public void setCourseId(int courseId) {
	this.courseId = courseId;
}
public String getCourseName() {
	return courseName;
}
public void setCourseName(String courseName) {
	this.courseName = courseName;
}
public String getCourseInfo() {
	return courseInfo;
}
public void setCourseInfo(String courseInfo) {
	this.courseInfo = courseInfo;
}
public int getMonth() {
	return month;
}
@Override
public String toString() {
	return "Courses [courseId=" + courseId + ", courseName=" + courseName + ", courseInfo=" + courseInfo + ", month="
			+ month + ", fees=" + fees + "]";
}
public void setMonth(int month) {
	this.month = month;
}
public double getFees() {
	return fees;
}
public void setFees(double fees) {
	this.fees = fees;
}


}

