package com.example.demo.Home.services;

import java.util.List;

//
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import com.example.demo.Home.repositories.UserRepo;

import jakarta.transaction.Transactional;
import model.User;

@Service
public class UserService {

    @Autowired
    private UserRepo ur;

    private BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();

    @Transactional
    public void registerUser(User user) {
        String encodedPassword = encoder.encode(user.getPassword());
        user.setPassword(encodedPassword);
        ur.save(user);
    }
    public User login(String username, String rawPassword) {
        User user = ur.findByUsername(username);
        if (user != null && encoder.matches(rawPassword, user.getPassword())) {
            return user;
        }
        return null;
    }
    public List<User> getAllUsers() {
        return ur.findAll();
    }

    public User getUserById(Integer id) {
        return ur.findById(id).orElse(null);
    }


    public void saveUser(User user) {
        ur.save(user);
    }
//    public boolean checkLogin(String username, String rawPassword) {
//        User user = ur.findByUsername(username);
//        if (user != null) {
//            return encoder.matches(rawPassword, user.getPassword());
//        }
//        return false;
//    }
}