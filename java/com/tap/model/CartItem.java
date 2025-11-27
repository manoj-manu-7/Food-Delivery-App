package com.tap.model;

public class CartItem {
	
	private int itemId;
	private int restaurantId;
	private String name;
	private float price;
	private int quantity;
	private String getImagePath;
	
	public CartItem() {
		// TODO Auto-generated constructor stub
	}

	

	
	public CartItem(int itemId, int restaurantId, String name, float price, int quantity,String getImagePath) {
		super();
		this.itemId = itemId;
		this.restaurantId = restaurantId;
		this.name = name;
		this.price = price;
		this.quantity = quantity;
		this.getImagePath=getImagePath;
	}

	public int getRestaurantId() {
		return restaurantId;
	}

	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}

	


	public String getGetImagePath() {
		return getImagePath;
	}




	public void setGetImagePath(String getImagePath) {
		this.getImagePath = getImagePath;
	}




	public int getItemId() {
		return itemId;
	}

	public void setItemId(int menuId) {
		this.itemId = menuId;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public float getPrice() {
		return price;
	}

	public void setPrice(float price) {
		this.price = price;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}




	

	

}
