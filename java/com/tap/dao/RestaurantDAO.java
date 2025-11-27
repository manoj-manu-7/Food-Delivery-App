package com.tap.dao;

import java.util.List;

import com.tap.model.Restaurant;

public interface RestaurantDAO {
		
		void addRestaurant(Restaurant r);
		Restaurant getRestaurant(int id);
		void UpdateRestaurant(Restaurant r);
		void deleteRestaurant(int id);
		List<Restaurant> getAllRestaurant();

}

