package com.example.demo.Home.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.Home.repositories.ProductRepo;

import model.Product;
import net.sf.jasperreports.engine.JasperPrint;


@Service
public class ProductService {

    @Autowired
    private ProductRepo productRepo;

    public List<Product> getAllProducts() {
        return productRepo.findAll();
    }

    public Product getProductById(int id) {
        return productRepo.findById(id).orElse(null);
    }

    public void saveProduct(Product product) {
        productRepo.save(product);
    }
    
    public void deleteProduct(int id) {
        productRepo.deleteById(id);
    }
    
//    public List<Product> getFilteredProducts(String search, String sort) {
//        List<Product> list;
//        if (search != null && !search.isEmpty()) {
//            list = productRepo.findByNameContainingIgnoreCase(search);
//        } else {
//            list = productRepo.findAll();
//        }
//
////        // Sortiranje u memoriji (najlakše za seminarski)
////        if ("priceAsc".equals(sort)) {
////            list.sort(Comparator.comparing(Product::getPrice));
////        } else if ("priceDesc".equals(sort)) {
////            list.sort(Comparator.comparing(Product::getPrice).reversed());
////        }
//        return list;
//    }
    public List<Product> getFilteredProducts(String search, String sort) {
        String query = (search == null) ? "" : search;

        if ("priceAsc".equals(sort)) return productRepo.findByNameContainingIgnoreCaseOrderByPriceAsc(query);
        if ("priceDesc".equals(sort)) return productRepo.findByNameContainingIgnoreCaseOrderByPriceDesc(query);
        
        if ("nameAsc".equals(sort)) return productRepo.findByNameContainingIgnoreCaseOrderByNameAsc(query);
        if ("nameDesc".equals(sort)) return productRepo.findByNameContainingIgnoreCaseOrderByNameDesc(query);
        
        if ("catAsc".equals(sort)) return productRepo.findByNameContainingIgnoreCaseOrderByCategoryNameAsc(query);
        if ("catDesc".equals(sort)) return productRepo.findByNameContainingIgnoreCaseOrderByCategoryNameDesc(query);

        return productRepo.findByNameContainingIgnoreCase(query);
    }
    

}
