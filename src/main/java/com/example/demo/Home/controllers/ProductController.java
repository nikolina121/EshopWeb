package com.example.demo.Home.controllers;

import java.io.OutputStream;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.demo.Home.services.OrderService;
import com.example.demo.Home.services.ProductService;
import com.example.demo.security.CustomUserDetail;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Order;
import model.OrderItem;
import model.Product;
import model.User;
import net.sf.jasperreports.engine.JasperExportManager;
import net.sf.jasperreports.engine.JasperPrint;

@Controller
@RequestMapping("/proizvodi")
public class ProductController {

	@Autowired
	private ProductService productService;

	@Autowired
	private OrderService orderService;

	@PostMapping("/korpa/dodaj")
	public String dodaj(@RequestParam int id, @RequestParam int kolicina, HttpSession session,
			@RequestHeader(value = "referer", required = false) String referer) {

		List<OrderItem> korpa = (List<OrderItem>) session.getAttribute("korpa");
		if (korpa == null) {
			korpa = new ArrayList<>();
		}

		Product p = productService.getProductById(id);

		OrderItem stavka = new OrderItem();
		stavka.setProduct(p);
		stavka.setQuantity(kolicina);
		stavka.setPriceAtPurchase(p.getPrice());

		korpa.add(stavka);
		session.setAttribute("korpa", korpa);

		return (referer != null) ? "redirect:" + referer : "redirect:/proizvodi/lista";
	}

	@PostMapping("/korpa/izbaci")
	public String izbaci(@RequestParam int id, HttpSession session,
			@RequestHeader(value = "referer", required = false) String referer) {
		List<OrderItem> korpa = (List<OrderItem>) session.getAttribute("korpa");

		if (korpa != null) {
			korpa.removeIf(stavka -> stavka.getProduct().getId() == id);
		}

		return (referer != null) ? "redirect:" + referer : "redirect:/proizvodi/lista";
	}


	@GetMapping("/lista")
	public String prikaziListu(@RequestParam(required = false) String search, 
	                          @RequestParam(required = false) String sort, 
	                          Model model, 
	                          HttpSession session,
	                          Authentication auth) {
	    
	    model.addAttribute("proizvodi", productService.getFilteredProducts(search, sort));

	    if (auth != null && auth.isAuthenticated()) {
	    	CustomUserDetail userDetails = (CustomUserDetail) auth.getPrincipal();
	        User user = userDetails.getUser();
	        List<Order> istorija = orderService.getOrdersByUser(user);
	        model.addAttribute("username",user.getUsername());
	        model.addAttribute("istorijaNarudzbina", istorija);
	    }
	    
	    return "proizvodi/lista"; 
	}


	@PostMapping("/checkout")
	public String zavrsiKupovinu(HttpSession session, RedirectAttributes ra, Authentication auth) {

		List<OrderItem> korpa = (List<OrderItem>) session.getAttribute("korpa");

		if (auth == null || !auth.isAuthenticated()) {
			return "redirect:/";
		} else {

			CustomUserDetail userDetail = (CustomUserDetail) auth.getPrincipal();
			User user = userDetail.getUser();

			System.out.println("Kupovinu vrši: " + user.getFirstName());

			if (korpa == null || korpa.isEmpty()) {
				ra.addFlashAttribute("error", "Korpa je prazna!");
				return "redirect:/proizvodi/lista";
			}
			
			Order order = new Order();
			order.setUser(user);
			order.setOrderDate(new Timestamp(System.currentTimeMillis()));

			BigDecimal ukupno = BigDecimal.ZERO;
			for (OrderItem stavka : korpa) {
				BigDecimal cenaStavke = stavka.getPriceAtPurchase().multiply(new BigDecimal(stavka.getQuantity()));
				ukupno = ukupno.add(cenaStavke);
			}
			order.setTotalPrice(ukupno);

			for (OrderItem stavka : korpa) {
				stavka.setOrder(order); 
				
				Product p = stavka.getProduct();
				p.setStockQuantity(p.getStockQuantity() - stavka.getQuantity());
				productService.saveProduct(p); 
			}

			order.setOrderItems(korpa);

			// 4. Čuvanje u bazu (uz CascadeType.ALL u Order klasi, sačuvaće i stavke)
			orderService.saveOrder(order);

			session.removeAttribute("korpa");
			ra.addFlashAttribute("success", "Uspešno ste izvršili narudžbinu!");
			
			return "redirect:/proizvodi/lista";
		}

	}

	@GetMapping("/izvestaj/istorija")
	public void getIzvestajIstorija(Authentication auth, HttpServletResponse response) {
		try {
			if (auth != null && auth.isAuthenticated()) {
				// Pozivamo servis koji vraća JasperPrint
				CustomUserDetail userDetails = (CustomUserDetail) auth.getPrincipal();
				User user = userDetails.getUser();
				JasperPrint jasperPrint = orderService.kreirajIzvestajIstorija(user);

				response.setContentType("application/x-download");
				response.addHeader("Content-disposition",
						"attachment; filename=IstorijaNarudzbina_" + user.getUsername() + ".pdf");

				OutputStream out = response.getOutputStream();
				JasperExportManager.exportReportToPdfStream(jasperPrint, out);
				out.close();
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}