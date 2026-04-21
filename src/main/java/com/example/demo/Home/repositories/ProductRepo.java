package com.example.demo.Home.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import model.Product;

@Repository
public interface ProductRepo extends JpaRepository<Product, Integer> {
	List<Product> findByNameContainingIgnoreCase(String name);
	List<Product> findByNameContainingIgnoreCaseOrderByNameAsc(String name);
    List<Product> findByNameContainingIgnoreCaseOrderByNameDesc(String name);
    
    List<Product> findByNameContainingIgnoreCaseOrderByPriceAsc(String name);
    List<Product> findByNameContainingIgnoreCaseOrderByPriceDesc(String name);
    
    List<Product> findByNameContainingIgnoreCaseOrderByCategoryNameAsc(String name);
    List<Product> findByNameContainingIgnoreCaseOrderByCategoryNameDesc(String name);
}