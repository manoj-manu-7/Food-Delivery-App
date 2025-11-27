package com.tap.dao;

import java.util.List;

import com.tap.model.Menu;

public interface MenuDAO {
	
	void addMenu(Menu m);
	Menu getMenu(int id);
	void UpdateMenu(Menu m);
	void deleteMenu(int id);
	List<Menu> getAllMenu();

}
