package in.pentagonspace.studentapp.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import in.pentagonspace.studentapp.connection.connector;
import in.pentagonspace.studentapp.dto.Courses;

public class courseDAOImp implements coursesDAO{
	private Connection con;
	public courseDAOImp() {
		this.con=connector.requestConnection();
	}
	@Override
	public boolean insertCourses(Courses c) {
		String query="insert into courses values(0,?,?,?,?)";
		int res=0;
		try {
			PreparedStatement ps=con.prepareStatement(query);
			ps.setString(1,c.getCourseName());
			ps.setString(2,c.getCourseInfo());
			ps.setInt(3, c.getMonth());
			ps.setDouble(4, c.getFees());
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
	public boolean updateCourses(Courses c) {
		String query="update courses set course_Name=?,course_inf=?,month=?,fees=? where course_id=?";
		int res=0;
		try {
			PreparedStatement ps=con.prepareStatement(query);
			ps.setString(1,c.getCourseName());
			ps.setString(2,c.getCourseInfo());
			ps.setInt(3, c.getMonth());
			ps.setDouble(4,c.getFees());
			ps.setInt(5, c.getCourseId());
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
	public boolean deleteCourses(Courses c) {
		String query="delete from courses where course_id=?";
		int res=0;
		try {
			PreparedStatement ps=con.prepareStatement(query);
			ps.setInt(1, c.getCourseId());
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
	public Courses getCourse(int courseId) {
		String query="select * from courses where course_id=?";
		Courses c=null;
		try {
			PreparedStatement ps=con.prepareStatement(query);
			ps.setInt(1,courseId);
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				c=new Courses();
				c.setCourseId(rs.getInt(1));
				c.setCourseName(rs.getString(2));
				c.setCourseInfo(rs.getString(3));
				c.setMonth(rs.getInt(4));
				c.setFees(rs.getDouble(5));
				
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return c;
	}

	@Override
	public ArrayList<Courses> getCourse() {
		String query="select * from courses";
		ArrayList<Courses> course=new ArrayList<>();
		Courses c=null;
		try {
			PreparedStatement ps=con.prepareStatement(query);
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				c=new Courses();
				c.setCourseId(rs.getInt(1));
				c.setCourseName(rs.getString(2));
				c.setCourseInfo(rs.getString(3));
				c.setMonth(rs.getInt(4));
				c.setFees(rs.getDouble(5));
				course.add(c);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return course;
	}

}
