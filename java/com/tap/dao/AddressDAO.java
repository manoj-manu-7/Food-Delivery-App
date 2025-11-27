package com.tap.dao;

import java.util.List;

import com.tap.model.Address;
public interface AddressDAO
{

	void addAddress(Address a);
	Address getAddress(int id);
	void UpdateAddress(Address a);
	void deleteAddress(int id);
	List<Address> getAllAddress();
}
