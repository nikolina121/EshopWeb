package com.example.demo.Home.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import model.Order;
import model.User;

public interface OrderRepo extends JpaRepository<Order, Integer> {
	List<Order> findByUserOrderByOrderDateDesc(User user);
} 