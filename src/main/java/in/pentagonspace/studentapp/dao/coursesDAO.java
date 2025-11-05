package in.pentagonspace.studentapp.dao;

import java.util.ArrayList;

import in.pentagonspace.studentapp.dto.Courses;

public interface coursesDAO {
public boolean insertCourses(Courses c);
public boolean updateCourses(Courses c);
public boolean deleteCourses(Courses c);
public Courses getCourse(int courseId);
public 	ArrayList<Courses> getCourse();
}
