package com.tap.daoimpl;


import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.MenuDAO;
import com.tap.model.Menu;
import com.tap.util.DBConnection;

public class MenuDAOImpl implements MenuDAO {

	private static final String INSERT_QUERY = "INSERT INTO `menu`(`restaurantId`, `itemName`, `description`, `price`, `ratings`, `isAvailable`, `imagePath`)"
			+ "VALUES(?,?,?,?,?,?,?)";
	private static final String SELECT_QUERY = "SELECT * FROM `menu` WHERE `menuId`=?";
	private static final String UPDATE_QUERY = "UPDATE `menu` SET `restaurantId`=?, `itemName`=?, `description`=?, `price`=?, `ratings`=?, `isAvailable`=?, `imagePath`=?"
			+ "WHERE `menuId`=?";
	private static final String DELETE_QUERY = "DELETE FROM `menu` WHERE `menuId`=?";
	private static final String SELECT_ALL_QUERY = "SELECT * FROM `menu`";
	private static final String GET_MENU_BY_RESTAURANT_ID = "SELECT * FROM `menu` WHERE `restaurantId`=?";

	@Override
	public void addMenu(Menu m) {
		
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(INSERT_QUERY);) {
			

			
			pstmt.setInt(1, m.getRestaurantId());
			pstmt.setString(2, m.getItemName());
			pstmt.setString(3, m.getDescription());
			pstmt.setFloat(4, m.getPrice());
			pstmt.setFloat(5, m.getRatings());
			pstmt.setInt(6, m.getIsAvailable());
			pstmt.setString(7, m.getImagePath());
			
			
			
			int res = pstmt.executeUpdate();
			

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	@Override
	public Menu getMenu(int id) {
		Menu m=null;
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(SELECT_QUERY);) {
			
			pstmt.setInt(1, id);
			
			ResultSet res=pstmt.executeQuery();
			while(res.next()) {
				//`menuId`, `restaurantId`, `itemName`, `description`, `price`, `ratings`, `isAvailable`, `imagePath`
				int menuId=res.getInt("menuId");
				int restaurantId=res.getInt("restaurantId");
				String itemName=res.getString("itemName");
				String description=res.getString("description");
				float price=res.getFloat("price");
				float ratings=res.getFloat("ratings");
				int isAvailable=res.getInt("isAvailable");
				String imagePath=res.getString("imagePath");
				
				m=new Menu(menuId, restaurantId, itemName, description, price, ratings, isAvailable, imagePath);
				
				
			}
			
			

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} 
		return m;
	}

	@Override
	public void UpdateMenu(Menu m) {
		
		try(Connection connection=DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(UPDATE_QUERY);) {
			
			pstmt.setInt(1, m.getRestaurantId());
			pstmt.setString(2, m.getItemName());
			pstmt.setString(3, m.getDescription());
			pstmt.setFloat(4, m.getPrice());
			pstmt.setFloat(5, m.getRatings());
			pstmt.setInt(6, m.getIsAvailable());
			pstmt.setString(7,m.getImagePath());
			
			
			pstmt.setInt(8, m.getMenuId());
			
			
			int res=pstmt.executeUpdate();
			
			
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	@Override
	public void deleteMenu(int id) {
		try(Connection connection=DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(DELETE_QUERY);) {
			
			pstmt.setInt(1, id);
			
			int res=pstmt.executeUpdate();
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	@Override
	public List<Menu> getAllMenu() {
		List<Menu> list=new ArrayList<Menu>();
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(SELECT_ALL_QUERY);) {
			
			ResultSet res=pstmt.executeQuery();
			while(res.next()) {
				int menuId=res.getInt("menuId");
				int restaurantId=res.getInt("restaurantId");
				String itemName=res.getString("itemName");
				String description=res.getString("description");
				float price=res.getFloat("price");
				float ratings=res.getFloat("ratings");
				int isAvailable=res.getInt("isAvailable");
				String imagePath=res.getString("imagePath");
				
				Menu m=new Menu(menuId, restaurantId, itemName, description, price, ratings, isAvailable, imagePath);
				list.add(m);
				
			}
			
			

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} 
		
		return list;
	}
	
	public List<Menu> getMenuByRestaurantId(int id){
		Menu m=null;;
		List<Menu> list=new ArrayList<Menu>();
			try {
				Connection connection=DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(GET_MENU_BY_RESTAURANT_ID);
				pstmt.setInt(1, id);
				ResultSet res=pstmt.executeQuery();
				while(res.next())
				{
					int menuId=res.getInt("menuId");
					int restaurantId=res.getInt("restaurantId");
					String itemName=res.getString("itemName");
					String description=res.getString("description");
					float price=res.getFloat("price");
					float ratings=res.getFloat("ratings");
					int isAvailable=res.getInt("isAvailable");
					String imagePath=res.getString("imagePath");
					
					m=new Menu(menuId, restaurantId, itemName, description, price, ratings, isAvailable, imagePath);
					list.add(m);
				}
				
				
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
				return list;
			
		
		
		
		
		
	}
	

}
