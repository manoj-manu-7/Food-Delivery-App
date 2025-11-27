package com.tap.daoimpl;


import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.RestaurantDAO;
import com.tap.model.Restaurant;
import com.tap.util.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {

	private static final String INSERT_QUERY = "INSERT INTO `restaurant`(`name`, `address`, `phone`, `rating`, `cusineType`, `isActive`, `eta`, `adminUserId`, `ImagePath`)"
			+ "values(?,?,?,?,?,?,?,?,?)";
	private static final String SELECT_QUERY = "SELECT * FROM `restaurant` WHERE `resturantid`=?";
	private static final String UPDATE_QUERY = "UPDATE `restaurant` SET `name`=?, `address`=?, `phone`=?, `rating`=?, `cusineType`=?, `isActive`=?, `eta`=?, `adminUserId`=?, `ImagePath`=?"
			+ "WHERE `resturantid`=?";
	private static final String DELETE_QUERY = "DELETE FROM `restaurant` WHERE `resturantid`=?";
	private static final String SELECT_ALL_QUERY = "SELECT * FROM `restaurant`";

	@Override
	public void addRestaurant(Restaurant r) {
		
		
		try(Connection connection=DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(INSERT_QUERY);) {
			
			
			pstmt.setString(1, r.getName());
			pstmt.setString(2, r.getAddress());
			pstmt.setString(3, r.getPhone());
			pstmt.setFloat(4, r.getRating());
			pstmt.setString(5, r.getCusineType());
			pstmt.setInt(6, r.getIsActive());
			pstmt.setInt(7, r.getEta());
			pstmt.setInt(8, r.getAdminUserId());
			pstmt.setString(9,r.getImagePath());


			int res = pstmt.executeUpdate();
			
			
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

	@Override
	public Restaurant getRestaurant(int id) {
		Restaurant r=null;
		
		try(Connection connection=DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(SELECT_QUERY);) {
						
			pstmt.setInt(1, id);
			
			ResultSet res=pstmt.executeQuery();
			
			while(res.next())
			{
				 int restaurantId=res.getInt("resturantid");
				 String name=res.getString("name");
				 String address=res.getString("address");
				 String phone=res.getString("phone");
				 float rating=res.getFloat("rating");
				 String cusineType=res.getString("cusineType");
				 int isActive=res.getInt("isActive");;
				 int eta=res.getInt("eta");;
				 int adminUserId=res.getInt("adminUserId");;
				 String imagePath=res.getString("ImagePath");
				 
				 r=new Restaurant(restaurantId, name, address, phone, rating, cusineType, isActive, eta, adminUserId, imagePath);
			}
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return r;
	}

	@Override
	public void UpdateRestaurant(Restaurant r) {
		
		
		try(Connection connection=DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(UPDATE_QUERY);) {
			
			pstmt.setString(1, r.getName());
			pstmt.setString(2, r.getAddress());
			pstmt.setString(3, r.getPhone());
			pstmt.setFloat(4, r.getRating());
			pstmt.setString(5, r.getCusineType());
			pstmt.setInt(6, r.getIsActive());
			pstmt.setInt(7, r.getEta());
			pstmt.setInt(8, r.getAdminUserId());
			pstmt.setString(9, r.getImagePath());
			
			pstmt.setInt(10, r.getRestaurantId());
			
			int res=pstmt.executeUpdate();
			
			
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

	@Override
	public void deleteRestaurant(int id) {
		
		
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
	public List<Restaurant> getAllRestaurant() {
		
		List<Restaurant> list=new ArrayList<Restaurant>();
		
		try{
			
			Connection connection=DBConnection.getConnection();
			PreparedStatement pstmt=connection.prepareStatement(SELECT_ALL_QUERY);
			
			
			ResultSet res=pstmt.executeQuery();
			
			while(res.next()) {
				
				int restaurantId=res.getInt("resturantid");
				 String name=res.getString("name");
				 String address=res.getString("address");
				 String phone=res.getString("phone");
				 float rating=res.getFloat("rating");
				 String cusineType=res.getString("cusineType");
				 int isActive=res.getInt("isActive");;
				 int eta=res.getInt("eta");;
				 int adminUserId=res.getInt("adminUserId");;
				 String imagePath=res.getString("ImagePath");
				 
				 Restaurant r=new Restaurant(restaurantId, name, address, phone, rating, cusineType, isActive, eta, adminUserId, imagePath);
				 list.add(r);
			}
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return list;
	}
	
	

}
