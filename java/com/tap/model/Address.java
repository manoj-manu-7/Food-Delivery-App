package com.tap.model;

public class Address {
	
	private int addressId;
	private int userId;
	private String name;
	private String phone;
	private String address;
	private String city;
	private int pincode;
	
	public Address() {
		// TODO Auto-generated constructor stub
	}
	
	
	
	public Address(int addressId, int userId, String name, String phone, String address, String city, int pincode) {
		super();
		this.userId = userId;
		this.addressId = addressId;
		this.name = name;
		this.phone = phone;
		this.address = address;
		this.city = city;
		this.pincode = pincode;
	}

	public Address(int userId, String name, String phone, String address, String city, int pincode) {
		super();
		this.userId=userId;
		this.name = name;
		this.phone = phone;
		this.address = address;
		this.city = city;
		this.pincode = pincode;
	}

	
	public int getUserId() {
		return userId;
	}



	public void setUserId(int userId) {
		this.userId = userId;
	}



	public int getAddressId() {
		return addressId;
	}

	public void setAddressId(int addressId) {
		this.addressId = addressId;
	}

	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getPhone() {
		return phone;
	}
	public void setPhone(String phone) {
		this.phone = phone;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public String getCity() {
		return city;
	}
	public void setCity(String city) {
		this.city = city;
	}
	public int getPincode() {
		return pincode;
	}
	public void setPincode(int pincode) {
		this.pincode = pincode;
	}
	
	

}
