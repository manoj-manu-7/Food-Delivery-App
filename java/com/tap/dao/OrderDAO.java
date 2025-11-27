package com.tap.dao;

import java.util.List;

import com.tap.model.Order;

public interface OrderDAO {
	
	int addOrder(Order o);
	Order getOrder(int id);
	void UpdateOrder(Order o);
	void deleteOrder(int id);
	List<Order> getAllOrder();

}
