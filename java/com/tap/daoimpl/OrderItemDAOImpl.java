package com.tap.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.OrderItemDAO;
import com.tap.model.OrderItem;
import com.tap.util.DBConnection;

public class OrderItemDAOImpl implements OrderItemDAO {

	private static final String INSERT_QUERY = "INSERT INTO `orderitem`(`orderId`, `itemId`, `quantity`, `totalPrice`)"
			+ "VALUES(?,?,?,?)";
	private static final String SELECT_QUERY = "SELECT * from `orderitem` WHERE `orderitemId`=?";
	private static final String UPDATE_QUERY = "UPDATE `orderitem` SET `orderId`=?, `itemId`=?, `quantity`=?, `totalPrice`=?"
			+ "WHERE `orderitemId`=?";
	private static final String DELETE_QUERY = "DELETE FROM `orderitem` WHERE `orderitemId`=?";
	private static final String SELECT_ALL_QUERY = "SELECT * FROM `orderitem`";
	private static final String SELECT_ALL_BY_ORDERID_QUERY = "SELECT * FROM `orderitem` WHERE `orderId`=?";

	@Override
	public void addOrderItem(OrderItem oi) {
		try(Connection connection=DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(INSERT_QUERY);){
			
			pstmt.setInt(1, oi.getOrderId());
			pstmt.setInt(2, oi.getItemId());
			pstmt.setInt(3, oi.getQuantity());
			pstmt.setFloat(4, oi.getTotalPrice());
			
			int res=pstmt.executeUpdate();
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

	@Override
	public List<OrderItem> getOrderItem(int id) {
        List<OrderItem> list=new ArrayList<OrderItem>();
		OrderItem oi=null;
		try(Connection connection=DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(SELECT_QUERY);){
			
			pstmt.setInt(1, id);
			
			
			ResultSet res=pstmt.executeQuery();
			
			while(res.next()) {
				
				int orderitemId=res.getInt("orderitemId");
				int orderId=res.getInt("orderId");
				int itemId=res.getInt("itemId");
				int quantity=res.getInt("quantity");
				float totalPrice=res.getFloat("totalPrice");
				
				 oi=new OrderItem(orderitemId, orderId, itemId, quantity, totalPrice);
				 
				 list.add(oi);
				 
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return list;
	}

	@Override
	public void UpdateOrderItem(OrderItem oi) {

		try(Connection connection=DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(UPDATE_QUERY);){
			pstmt.setInt(1, oi.getOrderId());
			pstmt.setInt(2, oi.getItemId());
			pstmt.setInt(3, oi.getQuantity());
			pstmt.setFloat(4, oi.getTotalPrice());
			pstmt.setInt(5, oi.getOrderItemId());
			
			int res=pstmt.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	@Override
	public void deleteOrderItem(int id) {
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
	public List<OrderItem> getAllOrderItem() {
		List<OrderItem> list=new ArrayList<OrderItem>();
		try(Connection connection =DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(SELECT_ALL_QUERY);) {
			
			ResultSet res=pstmt.executeQuery();
			
			while(res.next())
			{
				
				int orderitemId=res.getInt("orderitemId");
				int orderId=res.getInt("orderId");
				int itemId=res.getInt("itemId");
				int quantity=res.getInt("quantity");
				float totalPrice=res.getFloat("totalPrice");
				
				OrderItem oi=new OrderItem(orderitemId, orderId, itemId, quantity, totalPrice);
				
				
				list.add(oi);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return list;
	}
	
	
	public List<OrderItem> getAllOrderItemByOrderId(int id) {
		List<OrderItem> list=new ArrayList<OrderItem>();
		try(Connection connection =DBConnection.getConnection();
				PreparedStatement pstmt=connection.prepareStatement(SELECT_ALL_BY_ORDERID_QUERY);) {
			pstmt.setInt(1, id);
			ResultSet res=pstmt.executeQuery();
			
			while(res.next())
			{
				
				int orderitemId=res.getInt("orderitemId");
				int orderId=res.getInt("orderId");
				int itemId=res.getInt("itemId");
				int quantity=res.getInt("quantity");
				float totalPrice=res.getFloat("totalPrice");
				
				OrderItem oi=new OrderItem(orderitemId, orderId, itemId, quantity, totalPrice);
				
				
				list.add(oi);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return list;
	}

}
