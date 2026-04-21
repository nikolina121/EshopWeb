package com.example.demo.security;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

//pomoćna klasa za generisanje enkodovane lozinke (koja se čuva u bazi) na osnovu plain texta
public class GeneratePassword {
	public static void main(String[] args) {
      String password = "risNastava!";
      BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();
      System.out.println(passwordEncoder.encode(password));
	}
}
