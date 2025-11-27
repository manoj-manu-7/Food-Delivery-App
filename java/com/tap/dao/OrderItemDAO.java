package com.tap.dao;

import java.util.List;

import com.tap.model.OrderItem;

public interface OrderItemDAO {

	
	void addOrderItem(OrderItem oi);
	List<OrderItem> getOrderItem(int id);
	void UpdateOrderItem(OrderItem oi);
	void deleteOrderItem(int id);
	List<OrderItem> getAllOrderItem();
}
