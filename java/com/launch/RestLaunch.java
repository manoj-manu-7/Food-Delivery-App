package com.launch;

import java.util.List;
import java.util.Scanner;

import com.tap.daoimpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;

public class RestLaunch {
	public static void main(String[] args) {
		
		Scanner s=new Scanner(System.in);
	

//		System.out.println("Enter the name");
//		String name=s.nextLine();
//		System.out.println("Enter the address");
//		String address=s.nextLine();
//		System.out.println("Enter the phone");
//		String phone=s.nextLine();
//		System.out.println("Enter the rating");
//		float rating=s.nextFloat();
//		System.out.println("Enter the cusineType");
//		String cusineType=s.next();
//		System.out.println("Enter the isActive");
//		int isActive=s.nextInt();
//		System.out.println("Enter the eta");
//		int eta=s.nextInt();
//		System.out.println("Enter the adminUserId");
//		int adminUserId=s.nextInt();
//		s.nextLine();
//		System.out.println("Enter the ImagePath");
//		String ImagePath=s.nextLine();
//		
//		Restaurant r=new Restaurant(name,address, phone, rating, cusineType, isActive, eta, adminUserId, ImagePath);
//		
//		RestaurantDAOImpl restaurant= new RestaurantDAOImpl();
//		restaurant.addRestaurant(r);
		
//		System.out.println("Enter the id to fetch:");
//		int n=s.nextInt();
//		
//		RestaurantDAOImpl re=new RestaurantDAOImpl();
//		Restaurant restraunt=re.getRestaurant(n);
//		System.out.println(restraunt.toString());
		
//		System.out.println("Enter the id");
//		int resturantid=s.nextInt();
//		s.nextLine();
//		System.out.println("Enter the name if u want to update");
//		String name=s.nextLine();
//		System.out.println("Enter the address if u want to update");
//		String address=s.nextLine();
//		System.out.println("Enter the phone if u want to update");
//		String phone=s.nextLine();
//		System.out.println("Enter the rating if u want to update");
//		Float rating=s.nextFloat();
//		s.nextLine();
//		System.out.println("Enter the cusineType if u want to update");
//		String cusineType=s.nextLine();
//		System.out.println("Enter the isActive if u want to update");
//		int isActive=s.nextInt();
//		System.out.println("Enter the eta if u want to update");
//		int eta=s.nextInt();
//		System.out.println("Enter the adminUserId if u want to update");
//		int adminUserId=s.nextInt();
//		s.nextLine();
//		System.out.println("Enter the ImagePath if u want to update");
//		String ImagePath=s.nextLine();
//		
//		
//		
//		
//		
//		
//		Restaurant r=new Restaurant(resturantid, name, address, phone, resturantid, cusineType, isActive, eta, adminUserId, ImagePath);
//		RestaurantDAOImpl re=new RestaurantDAOImpl();
//		re.UpdateRestaurant(r);
//		
		RestaurantDAOImpl rest=new RestaurantDAOImpl();
		List<Restaurant> res=rest.getAllRestaurant();
		for(Restaurant r: res) {
			System.out.println(r);
		}
		
		
		
		
	}

}
