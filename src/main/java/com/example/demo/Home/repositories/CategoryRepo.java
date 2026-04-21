package com.example.demo.Home.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import model.Category;

@Repository
public interface CategoryRepo extends JpaRepository<Category, Integer> {
   
}