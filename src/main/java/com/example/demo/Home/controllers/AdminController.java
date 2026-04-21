package com.example.demo.Home.controllers;

import java.io.IOException;
import java.io.InputStream;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.temporal.TemporalAdjusters;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.example.demo.Home.services.CategoryService;
import com.example.demo.Home.services.OrderService;
import com.example.demo.Home.services.ProductService;
import com.example.demo.Home.services.UserService;

import jakarta.servlet.http.HttpServletResponse;
import model.Order;
import model.OrderItem;
import model.Product;
import model.User;
import net.sf.jasperreports.engine.JasperCompileManager;
import net.sf.jasperreports.engine.JasperExportManager;
import net.sf.jasperreports.engine.JasperFillManager;
import net.sf.jasperreports.engine.JasperPrint;
import net.sf.jasperreports.engine.JasperReport;
import net.sf.jasperreports.engine.data.JRBeanCollectionDataSource;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private ProductService productService; 

    @Autowired
    private UserService userService;
    
    @Autowired
    private OrderService orderService;
    
    @Autowired
    private CategoryService categoryService;

    @GetMapping("/panel")
    public String adminPanel(Model model) {
        List<Order> sveNarudzbine = orderService.getAllOrders();
        List<Product> sviProizvodi = productService.getAllProducts();
        
        int trenutniMesec = LocalDate.now().getMonthValue();
        int trenutnaGodina = LocalDate.now().getYear();
        
        // Za filtriranje koriscen je Stream API
        long narudzbineOvajMesec = sveNarudzbine.stream()
            .filter(n -> {
                if (n.getOrderDate() == null) return false;
                
                LocalDateTime ldt = n.getOrderDate().toLocalDateTime();
                return ldt.getMonthValue() == trenutniMesec && ldt.getYear() == trenutnaGodina;
            })
            .count();
        
        long brojKriticnih = sviProizvodi.stream()
            .filter(p -> p.getStockQuantity() < 5)
            .count();
        
        model.addAttribute("ukupnoProizvoda", sviProizvodi.size());
        model.addAttribute("kriticno", brojKriticnih);
            
        BigDecimal novacOvajMesec = sveNarudzbine.stream()
        	    .filter(n -> {
        	        if (n.getOrderDate() == null) return false;
        	        LocalDateTime ldt = n.getOrderDate().toLocalDateTime();
        	        return ldt.getMonthValue() == trenutniMesec && ldt.getYear() == trenutnaGodina;
        	    })
        	    .map(Order::getTotalPrice)
        	    .filter(Objects::nonNull)
        	    .reduce(BigDecimal.ZERO, BigDecimal::add);

     // 1. Mapiramo sve stavke narudžbina u mapu: Proizvod -> Ukupna količina
        Map<Product, Integer> prodajaPoProizvodu = sveNarudzbine.stream()
            .flatMap(n -> n.getOrderItems().stream())
            .collect(Collectors.groupingBy(
                OrderItem::getProduct, 
                Collectors.summingInt(OrderItem::getQuantity)
            ));

        // 2. Pronalazimo proizvod sa maksimalnom kolicinom
        Product najprodavaniji = prodajaPoProizvodu.entrySet().stream()
            .max(Map.Entry.comparingByValue())
            .map(Map.Entry::getKey)
            .orElse(null);

        model.addAttribute("najprodavanijiProizvod", najprodavaniji);
        
        LocalDateTime pocetakOveNedelje = LocalDate.now()
        	    .with(TemporalAdjusters.previousOrSame(DayOfWeek.MONDAY))
        	    .atStartOfDay();

        	// Filtriramo narudzbine koje su nastale od tog trenutka
        	BigDecimal prometOveNedelje = sveNarudzbine.stream()
        	    .filter(n -> {
        	        if (n.getOrderDate() == null) return false;
        	        return n.getOrderDate().toLocalDateTime().isAfter(pocetakOveNedelje);
        	    })
        	    .map(Order::getTotalPrice)
        	    .filter(Objects::nonNull)
        	    .reduce(BigDecimal.ZERO, BigDecimal::add);

        	model.addAttribute("prometOveNedelje", prometOveNedelje);
        	model.addAttribute("datumPonedeljka", pocetakOveNedelje.toLocalDate());
        
        model.addAttribute("ukupnoNarudzbina", sveNarudzbine.size());
        model.addAttribute("narudzbineOvajMesec", narudzbineOvajMesec);
        model.addAttribute("novacOvajMesec", novacOvajMesec);
        model.addAttribute("ukupnoKorisnika", userService.getAllUsers().size());
        
        return "admin/dashboard"; 
    }
    @GetMapping("/komponente")
    public String sveKomponente(Model model) {
        model.addAttribute("proizvodi", productService.getAllProducts());
        model.addAttribute("kategorije", categoryService.getAllCategories());
        return "admin/komponente"; 
    }

    @PostMapping("/dodajProizvod")
    public String dodajIliIzmeniProizvod(@ModelAttribute Product product, 
                                         @RequestParam("slikaFajl") MultipartFile slikaFajl) {
        
        try {
            if (!slikaFajl.isEmpty()) {
                // 1. Ako je stigla nova slika cuvamo je (vazi i za NOVI i za STARI proizvod)
                String folder = "src/main/resources/static/images/";
                String fileName = System.currentTimeMillis() + "_" + slikaFajl.getOriginalFilename();
                Path path = Paths.get(folder + fileName);
                Files.copy(slikaFajl.getInputStream(), path, StandardCopyOption.REPLACE_EXISTING);
                
                product.setImagePath("/images/" + fileName);
            } else if (product.getId()!=0) {
                // 2. Ako slika nije stigla, ali proizvod ima ID radimo izmenu
                // Moramo sačuvati staru putanju da ne postane null
                Product postojeci = productService.getProductById(product.getId());
                if (postojeci != null) {
                    product.setImagePath(postojeci.getImagePath());
                }
            }
            // Ako je skroz novi proizvod (id == null) i nema slike, imagePath će ostati null/prazan
            
            productService.saveProduct(product);
            
        } catch (IOException e) {
            e.printStackTrace();
        }

        return "redirect:/admin/proizvodi";
    }

    @GetMapping("/izmeni/{id}")
    public String prikaziFormuZaIzmenu(@PathVariable Integer id, Model model) {
        model.addAttribute("proizvod", productService.getProductById(id));
        model.addAttribute("kategorije", categoryService.getAllCategories());
        return "admin/izmeni_proizvod"; 
    }
    @GetMapping("/narudzbine")
    public String sveNarudzbine(Model model) {
        model.addAttribute("narudzbine", orderService.getAllOrders());
        return "admin/narudzbine";
    }

    @GetMapping("/korisnici")
    public String sviKorisnici(Model model) {
        List<User> korisnici = userService.getAllUsers();
        System.out.println("Broj pronađenih korisnika: " + korisnici.size());

        model.addAttribute("sviKorisnici", korisnici); 
        return "admin/korisnici";
    }
    @PostMapping("/postaviAdmina")
    public String postaviAdmina(@RequestParam Integer userId) {
        User u = userService.getUserById(userId);
        if (u != null) {
            u.setRole("ADMIN");
            userService.saveUser(u);
        }
        return "redirect:/admin/korisnici";
    }
    
    @GetMapping("/admin/izvestaj/narudzbina/{id}")
    public void generisiPdfNarudzbine(@PathVariable Integer id, HttpServletResponse response) {
        try {

            Order order = orderService.getOrderById(id);
            List<OrderItem> stavke = order.getOrderItems(); // @OneToMany veza

            InputStream reportStream = getClass().getResourceAsStream("/jasperreports/detail_order.jrxml");
            JasperReport jr = JasperCompileManager.compileReport(reportStream);

            Map<String, Object> parameters = new HashMap<>();
            parameters.put("orderId", order.getId());
            parameters.put("datum", order.getOrderDate().toString());
            parameters.put("kupac", order.getUser().getFirstName() + " " + order.getUser().getLastName());
            parameters.put("ukupnaCena", order.getTotalPrice());

            JRBeanCollectionDataSource dataSource = new JRBeanCollectionDataSource(stavke);
            JasperPrint jp = JasperFillManager.fillReport(jr, parameters, dataSource);

            response.setContentType("application/pdf");
            response.setHeader("Content-Disposition", "inline; filename=narudzbina_" + id + ".pdf");
            
            JasperExportManager.exportReportToPdfStream(jp, response.getOutputStream());

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    @PostMapping("/izmeni-proizvod")
    public String izmeni(@RequestParam int id, @RequestParam BigDecimal price, @RequestParam String imagePath) {
        Product p = productService.getProductById(id);
        if (p != null) {
            p.setPrice(price);
            p.setImagePath(imagePath);
            productService.saveProduct(p);
        }
        return "redirect:/admin/dashboard";
    }

    @GetMapping("/izvestaj")
    public void generisiIzvestaj(HttpServletResponse response) {
        try {
            orderService.exportReport(response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}