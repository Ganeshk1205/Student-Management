package in.pentagonspace.studentapp.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import in.pentagonspace.studentapp.connection.connector;
import in.pentagonspace.studentapp.dto.student;

public class studentDAOImp implements studentDAO{
	private Connection con;
	public studentDAOImp() {
		this.con=connector.requestConnection();
	}
	@Override
	public boolean insertStudent(student s) {
		int res=0;
		String query="insert into student values (0,?,?,?,?,sysdate())";
		try {
			PreparedStatement ps=con.prepareStatement(query);
			ps.setString(1,s.getName());
			ps.setLong(2, s.getPhone());
			ps.setString(3,s.getMail());
			ps.setString(4,s.getPassword());
			res=ps.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		if(res>0) {
			return true;
		}
		else {
			return false;
		}
	}

	@Override
	public boolean updateStudent(student s) {
		String query="update student set name=?,phone=?,mail=?,password=? where id=?";
		int res=0;
		try {
			PreparedStatement ps=con.prepareStatement(query);
			ps.setString(1,s.getName());
			ps.setLong(2,s.getPhone());
			ps.setString(3,s.getMail());
			ps.setString(4, s.getPassword());
			ps.setInt(5, s.getId());
			 res=ps.executeUpdate();
			 
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		if(res>0) {
			return true;
		}
		else {
			return false;
		}
	}

	@Override
	public boolean deleteStudent(int id) {
		String query="delete from student where id=?";
		int res=0;
		try {
			PreparedStatement ps=con.prepareStatement(query);
			ps.setInt(1, id);
			res=ps.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		if(res>0) {
			return true;
		}
		else {
			return false;
		}
	}

	@Override
	public student getStudent(String mail, String password) {
		String query="select * from student where mail=? and password=? ";
		
		student s=null;
		
		
		try {
			PreparedStatement ps=con.prepareStatement(query);
			ps.setString(1,mail);
			ps.setString(2, password);
			ResultSet rs=ps.executeQuery();
			if(rs.next()) {
				s=new student();
				s.setId(rs.getInt(1));
				s.setName(rs.getString(2));
				s.setPhone(rs.getLong(3));
				s.setMail(rs.getString(4));
				s.setPassword(rs.getString(5));
				s.setDate(rs.getString(6));
			}
			 
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	return s;	
	}

	@Override
	public student getStudent(long phone, String mail) {
		student s=new student();
		String query="select * from student where phone=? and mail=?";
		try {
			PreparedStatement ps=con.prepareStatement(query);
			ps.setLong(1, phone);
			ps.setString(2, mail);
			ResultSet rs=ps.executeQuery();
			if(rs.next()) {
				s.setId(rs.getInt(1));
				s.setName(rs.getString(2));
				s.setPhone(rs.getLong(3));
				s.setMail(rs.getString(4));
				s.setPassword(rs.getString(5));
				s.setDate(rs.getString(6));
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return s;
	}

	@Override
	public ArrayList<student> getStudent() {
		String query="select * from student";
		ArrayList<student> students=new ArrayList<>();
		student s=null;
		try {
			PreparedStatement ps=con.prepareStatement(query);
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				s=new student();
				s.setId(rs.getInt(1));
				s.setName(rs.getString(2));
				s.setPhone(rs.getLong(3));
				s.setMail(rs.getString(4));
				s.setPassword(rs.getString(5));
				s.setDate(rs.getString(6));
				students.add(s);
			}
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return students;
	}

}

