package com.tap.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.UserDAO;
import com.tap.model.User;
import com.tap.util.DBConnection;

public class UserDAOimpl implements UserDAO {

	private static final String INSERT_QUERY = "INSERT INTO `user`(`name`,`username`,`password`,"
			+ "`email`,`phone`,`address`,`role`,`createdDate`,`lastLoginDate`) VALUES (?,?,?,?,?,?,?,?,?)";
	private static final String SELECT_QUERY = "SELECT * FROM `user` where `user_id`= ?";
	private static final String SELECT_QUERY1 = "SELECT * FROM `user` where `email`= ?";
	private static final String SELECT_ALL_QUERY = "SELECT * FROM `user`";
	private static final String UPDATE_QUERY = "UPDATE `user` SET `name`= ? `password`= ? `email`= ?"
			+ " `phone`= ? `address`= ? `role`= ?  WHERE `user_id`= ?";
	private static final String DELETE_QUERY = "DELETE FROM `user` WHERE `user_id`=? ";

	@Override
	public int addUser(User u) {
		int res = 0;
		try(Connection connection=DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(INSERT_QUERY);	) {
			
			
			pstmt.setString(1, u.getName());
			pstmt.setString(2,u.getUsername());
			pstmt.setString(3,u.getPassword());
			pstmt.setString(4,u.getEmail());
			pstmt.setString(5,u.getPhone());
			pstmt.setString(6,u.getAddress());
			pstmt.setString(7,u.getRole());
			pstmt.setTimestamp(8, new Timestamp(System.currentTimeMillis()));
			pstmt.setTimestamp(9,new Timestamp(System.currentTimeMillis()));
			
			
			res=pstmt.executeUpdate();
			System.out.println(res);
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return res;
		
	}

	@Override
	public User getUser(int id) {
		
		User u=null;
		try(Connection connection =DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(SELECT_QUERY);) {
			
			
			pstmt.setInt(1, id);
			
			ResultSet res=pstmt.executeQuery();
			
			while(res.next())
			{
				int userid=res.getInt("user_id");
				String name=res.getString("name");
				String username=res.getString("username");
				String password=res.getString("password");
				String email=res.getString("email");
				String phone=res.getString("phone");
				String address=res.getString("address");
				Timestamp createdDate=res.getTimestamp("createdDate");
				Timestamp lastLoginDate=res.getTimestamp("lastLoginDate");
				
				 u=new User(userid, name, username, password, email, phone, address, address, createdDate, lastLoginDate);
			}
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return u;
		
	}
	
	
	public User getUserByEmail(String email) {
		
		User u=null;
		try(Connection connection =DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(SELECT_QUERY1);) {
			
			
			pstmt.setString(1, email);
			
			ResultSet res=pstmt.executeQuery();
			
			while(res.next())
			{
				int userid=res.getInt("user_id");
				String name=res.getString("name");
				String username=res.getString("username");
				String password=res.getString("password");
				String useremail=res.getString("email");
				String phone=res.getString("phone");
				String address=res.getString("address");
				Timestamp createdDate=res.getTimestamp("createdDate");
				Timestamp lastLoginDate=res.getTimestamp("lastLoginDate");
				
				u=new User(userid, name, username, password, useremail, phone, address, address, createdDate, lastLoginDate);
			}
			
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return u;
		
	}

	@Override
	public void UpdateUser(User u) {
		try(Connection connection =DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(UPDATE_QUERY);) {
			
			pstmt.setString(1,u.getName());
			pstmt.setString(2,u.getPassword());
			pstmt.setString(3,u.getEmail());
			pstmt.setString(4,u.getPhone());
			pstmt.setString(5,u.getAddress());
			pstmt.setString(6,u.getRole());
			pstmt.setInt(7, u.getUser_id());
			
			int res=pstmt.executeUpdate();
			
			
			
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

	@Override
	public void deleteUser(int id) {
		
		
		try(Connection connection=DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(DELETE_QUERY);) {
			
			
			pstmt.setInt(1, id);
			
			int res=pstmt.executeUpdate();
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

	@Override
	public List<User> getAllUser() {
		
		List<User> list=new ArrayList<User>();
		User u=null;
		try(Connection connection =DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(SELECT_ALL_QUERY);) {
			
			
			
			
			ResultSet res=pstmt.executeQuery();
			
			while(res.next())
			{
				int userid=res.getInt("user_id");
				String name=res.getString("name");
				String username=res.getString("username");
				String password=res.getString("password");
				String email=res.getString("email");
				String phone=res.getString("phone");
				String address=res.getString("address");
				String role=res.getString("role");
				Timestamp createdDate=res.getTimestamp("createdDate");
				Timestamp lastLoginDate=res.getTimestamp("lastLoginDate");
				
				 u=new User(userid, name, username, password, email, phone, address, role, createdDate, lastLoginDate);
				 
				 list.add(u);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return list;
	}
	
	

}
