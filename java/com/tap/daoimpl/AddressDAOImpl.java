package com.tap.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.AddressDAO;
import com.tap.model.Address;
import com.tap.model.Menu;
import com.tap.util.DBConnection;

public class AddressDAOImpl implements AddressDAO {

	private static final String INSERT_QUERY = "INSERT INTO `address`(`userId`, `name`, `phone`, `address`, `city`, `pincode`)"
			+ "VALUES(?,?,?,?,?,?)";
	private static final String SELECT_QUERY = "SELECT * FROM `address` WHERE `addressId`=?";
	private static final String UPDATE_QUERY = "UPDATE `menu` SET `restaurantId`=?, `itemName`=?, `description`=?, `price`=?, `ratings`=?, `isAvailable`=?, `imagePath`=?"
			+ "WHERE `menuId`=?";
	private static final String DELETE_QUERY = "DELETE FROM `address` WHERE `addressId`=?";
	private static final String SELECT_ALL_QUERY = "SELECT * FROM `address`";
	private static final String GET_ADDRESS_BY_USER_ID = "SELECT * FROM `address` WHERE `userId`=?";
	@Override
	public void addAddress(Address a) {
		Connection connection=DBConnection.getConnection();
		try {
			PreparedStatement pstmt=connection.prepareStatement(INSERT_QUERY);
			
			pstmt.setInt(1, a.getUserId());
			pstmt.setString(2, a.getName());
			pstmt.setString(3, a.getPhone());
			pstmt.setString(4, a.getAddress());
			pstmt.setString(5, a.getCity());
			pstmt.setInt(6, a.getPincode());
			
			pstmt.executeUpdate();
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

	@Override
	public Address getAddress(int id) {
		Address a=null;
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(SELECT_QUERY);) {
			
			pstmt.setInt(1, id);
			
			ResultSet res=pstmt.executeQuery();
			while(res.next()) {

				int addressId=res.getInt("addressId");
				int userId=res.getInt("userId");
				String name=res.getString("name");
				String phone=res.getString("phone");
				String address=res.getString("address");
				String city=res.getString("city");
				int pincode=res.getInt("pincode");
				
				 a=new Address(addressId,userId,name,phone,address,city,pincode);
				
			}
			
			

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} 
		return a;
		
	}

	@Override
	public void UpdateAddress(Address a) {
		
		
	}

	@Override
	public void deleteAddress(int id) {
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
	public List<Address> getAllAddress() {
		List<Address> list=new ArrayList<Address>();
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(SELECT_ALL_QUERY);) {
			
			ResultSet res=pstmt.executeQuery();
			while(res.next()) {
				int addressId=res.getInt("addressId");
				int userId=res.getInt("userId");
				String name=res.getString("name");
				String phone=res.getString("phone");
				String address=res.getString("address");
				String city=res.getString("city");
				int pincode=res.getInt("pincode");
				
				Address a=new Address(addressId,userId,name,phone,address,city,pincode);
				list.add(a);
				
			}
			
			

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} 
		
		return list;
	}
	
	public List<Address> getAddressByUserId(int id){
		
		List<Address> list=new ArrayList<Address>();
			try {
				Connection connection=DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(GET_ADDRESS_BY_USER_ID);
				pstmt.setInt(1, id);
				ResultSet res=pstmt.executeQuery();
				while(res.next())
				{
					int addressId=res.getInt("addressId");
					int userId=res.getInt("userId");
					String name=res.getString("name");
					String phone=res.getString("phone");
					String address=res.getString("address");
					String city=res.getString("city");
					int pincode=res.getInt("pincode");
					
					Address a=new Address(addressId,userId,name,phone,address,city,pincode);
					list.add(a);
				}
				
				
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
				return list;
			
		
		
		
		
		
	}

}
