package com.example.demo.Home.controllers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.demo.Home.dtos.UserDTO;
import com.example.demo.Home.services.UserService;

import jakarta.validation.Valid;

@Controller
public class AuthController {

    @Autowired
    private UserService userService;

    @PostMapping("/register")
    public String register(@Valid @ModelAttribute("userDto") UserDTO userDto, 
                           BindingResult result, 
                           RedirectAttributes redirectAttributes) {

        if (result.hasErrors()) {
            String prvaGreska = result.getFieldError().getDefaultMessage();
            redirectAttributes.addFlashAttribute("greska_register", prvaGreska);
            return "redirect:/"; 
        }

        try {
            userService.registerUser(userDto); 
            redirectAttributes.addFlashAttribute("poruka_register", "Uspešna registracija! Dobrodošli u Embedded Universe.");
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