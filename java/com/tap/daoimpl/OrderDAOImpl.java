package com.tap.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.OrderDAO;
import com.tap.model.Order;

import com.tap.util.DBConnection;

public class OrderDAOImpl implements OrderDAO {

	private static final String INSERT_QUERY = "INSERT INTO `order`(`userId`, `restaurantId`, `orderDate`, `totalAmount`, `status`, `paymentMode`)"
			+ "VALUES(?,?,?,?,?,?)";
	private static final String SELECT_QUERY = "SELECT * FROM `order` WHERE `orderId`=?";
	private static final String UPDATE_QUERY = "UPDATE `order` SET `userId`=?, `restaurantId`=?, `orderDate`=?, `totalAmount`=?, `status`=?, `paymentMode`=?"
			+ "WHERE `orderId`=?";
	private static final String DELETE_QUERY = "DELETE FROM `order` WHERE `orderId`=?";
	private static final String SELECT_ALL_QUERY = "SELECT * FROM `order`";
	private static final String SELECT_ALL_BY_USERID_QUERY = "SELECT * FROM `order` WHERE `userId`=?";

	@Override
	public int addOrder(Order o) {
		int orderId=0;
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(INSERT_QUERY, Statement.RETURN_GENERATED_KEYS);) {
			
			pstmt.setInt(1, o.getUserId());
			pstmt.setInt(2, o.getRestaurantId());
			pstmt.setTimestamp(3, new Timestamp(System.currentTimeMillis()));
			pstmt.setFloat(4, o.getTotalAmount());
			pstmt.setString(5, o.getStatus());
			pstmt.setString(6, o.getPaymentMode());
			
			int res = pstmt.executeUpdate();
			if(res==0) {
				throw new SQLException("Creating order failed, no rows affected");
			}
			
			ResultSet ids=pstmt.getGeneratedKeys();
			while(ids.next()) {
				orderId=ids.getInt(1);
			}
			
			

		}
		catch (SQLException e) {
			
			e.printStackTrace();
		
		}
		return orderId;
		
	}

	@Override
	public Order getOrder(int id) {
		Order o=null;
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(SELECT_QUERY);) {
			
			pstmt.setInt(1, id);
			
			ResultSet res = pstmt.executeQuery();
			while(res.next()) {
				
				
				int orderId=res.getInt("orderId");
				int userId=res.getInt("userId");
				int restaurantId=res.getInt("restaurantId");
				Timestamp orderDate=res.getTimestamp("orderDate");
				Float totalAmount=res.getFloat("totalAmount");
				String status=res.getString("status");
				String paymentMode=res.getString("paymentMode");
				
				o=new Order(orderId, userId, restaurantId, orderDate, totalAmount, status, paymentMode);
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		
		}
		return o;
	}

	@Override
	public void UpdateOrder(Order o) {
		try(Connection connection =DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(UPDATE_QUERY);) {
					
			pstmt.setInt(1, o.getUserId());
			pstmt.setInt(2, o.getRestaurantId());
			pstmt.setTimestamp(3, new Timestamp(System.currentTimeMillis()));
			pstmt.setFloat(4, o.getTotalAmount());
			pstmt.setString(5, o.getStatus());
			pstmt.setString(6, o.getPaymentMode());
			pstmt.setInt(7, o.getOrderId());
			
			
			int res=pstmt.executeUpdate();
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

	@Override
	public void deleteOrder(int id) {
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
	public List<Order> getAllOrder() {
		List<Order> list=new ArrayList<Order>();
		try(Connection connection =DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(SELECT_ALL_QUERY);) {
			
			ResultSet res=pstmt.executeQuery();
			
			while(res.next())
			{
						
				int orderId=res.getInt("orderId");
				int userId=res.getInt("userId");
				int restaurantId=res.getInt("restaurantId");
				Timestamp orderDate=res.getTimestamp("orderDate");
				float totalAmount=res.getFloat("totalAmount");
				String status=res.getString("status");
				String paymentMode=res.getString("paymentMode");
				
				Order o=new Order(orderId, userId, restaurantId, orderDate, totalAmount, status, paymentMode);
				
				list.add(o);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return list;
		
	}
	
	public List<Order> getAllOrderByUserId(int id) {
		List<Order> list=new ArrayList<Order>();
		try(Connection connection =DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(SELECT_ALL_BY_USERID_QUERY);) {
			
			pstmt.setInt(1, id);
			ResultSet res=pstmt.executeQuery();
			
			while(res.next())
			{
						
				int orderId=res.getInt("orderId");
				int userId=res.getInt("userId");
				int restaurantId=res.getInt("restaurantId");
				Timestamp orderDate=res.getTimestamp("orderDate");
				float totalAmount=res.getFloat("totalAmount");
				String status=res.getString("status");
				String paymentMode=res.getString("paymentMode");
				
				Order o=new Order(orderId, userId, restaurantId, orderDate, totalAmount, status, paymentMode);
				
				list.add(o);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return list;
		
	}
	

}
