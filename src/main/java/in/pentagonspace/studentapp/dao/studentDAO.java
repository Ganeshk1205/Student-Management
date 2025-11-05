package in.pentagonspace.studentapp.dao;

import java.util.ArrayList;

import in.pentagonspace.studentapp.dto.student;

public interface studentDAO {
public boolean insertStudent(student s);
public boolean updateStudent(student s);
public boolean deleteStudent(int id);
public student getStudent(String mail,String password);
public student getStudent(long phone,String mail);
public ArrayList<student> getStudent();

}
