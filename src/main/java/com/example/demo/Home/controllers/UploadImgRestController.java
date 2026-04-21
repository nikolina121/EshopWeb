package com.example.demo.Home.controllers;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

@RestController
@RequestMapping("/api/admin/komponente")
public class UploadImgRestController {

	
	@PostMapping(value = "/dodajSliku", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<String> dodaj(@RequestPart("slika") MultipartFile file) {
        
        if (file.isEmpty()) {
            return ResponseEntity.badRequest().body("Fajl je prazan!");
        }

        try {
         
            String folderPutanja = System.getProperty("user.dir") + "/src/main/resources/static/images/";
            System.out.println("folder putanja"+folderPutanja);

            File directory = new File(folderPutanja);
            if (!directory.exists()) {
                directory.mkdirs();
            }

            String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();
            Path path = Paths.get(folderPutanja + fileName);
            
            Files.write(path, file.getBytes());

            return ResponseEntity.ok("Slika uspešno sačuvana kao: " + fileName);
            
        } catch (IOException e) {
            e.printStackTrace();
            return ResponseEntity.status(500).body("Greška pri čuvanju slike: " + e.getMessage());
        }
    }
}
