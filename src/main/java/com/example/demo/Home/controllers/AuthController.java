package com.example.demo.Home.controllers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.demo.Home.services.UserService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import model.User;

@Controller
public class AuthController {

    @Autowired
    private UserService userService;

    @PostMapping("/register")
    public String register(@ModelAttribute User user, RedirectAttributes redirectAttributes) {
        try {
            userService.registerUser(user); 
            redirectAttributes.addFlashAttribute("poruka_register", "Uspešna registracija! Sada se možete ulogovati.");
            return "redirect:/";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("greska_register", "Korisničko ime je zauzeto.");
            return "redirect:/";
        }
    }


    @GetMapping("/")
    public String index() {
        return "login/login";
    }


}