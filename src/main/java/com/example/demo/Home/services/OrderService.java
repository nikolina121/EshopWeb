package com.example.demo.Home.services;
import java.io.InputStream;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.jspecify.annotations.Nullable;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.example.demo.Home.repositories.OrderRepo;

import jakarta.servlet.http.HttpServletResponse;
import model.Order;

import model.User;
import net.sf.jasperreports.engine.JasperCompileManager;
import net.sf.jasperreports.engine.JasperExportManager;
import net.sf.jasperreports.engine.JasperFillManager;
import net.sf.jasperreports.engine.JasperPrint;
import net.sf.jasperreports.engine.JasperReport;
import net.sf.jasperreports.engine.data.JRBeanCollectionDataSource;

@Service
public class OrderService {

    @Autowired
    private OrderRepo orderRepo;

    @Transactional
    public void saveOrder(Order order) {
        orderRepo.save(order);
    }
    
    
    public List<Order> getOrdersByUser(User user) {
        return orderRepo.findByUserOrderByOrderDateDesc(user);
    }
    
    public JasperPrint kreirajIzvestajIstorija(User user) throws Exception {
        // 1. Dobavljanje podataka iz baze
        List<Order> narudzbine = orderRepo.findByUserOrderByOrderDateDesc(user);
        
        // 2. Učitavanje .jrxml fajla iz resources
        InputStream reportStream = getClass().getResourceAsStream("/jasperreports/istorijaNarudzbina.jrxml");
        
        // 3. Kompajliranje i popunjavanje
        JasperReport jr = JasperCompileManager.compileReport(reportStream);
        JRBeanCollectionDataSource dataSource = new JRBeanCollectionDataSource(narudzbine);
        
        Map<String, Object> parameters = new HashMap<>();
        parameters.put("imeKorisnika", user.getFirstName());
        parameters.put("prezimeKorisnika", user.getLastName());

        return JasperFillManager.fillReport(jr, parameters, dataSource);
    }
    
    public void exportReport(HttpServletResponse response) throws Exception {
        List<Order> orders = orderRepo.findAll();

        InputStream reportStream = getClass().getResourceAsStream("/reports/narudzbine_izvestaj.jasper");

        JRBeanCollectionDataSource dataSource = new JRBeanCollectionDataSource(orders);
        Map<String, Object> parameters = new HashMap<>();
        parameters.put("naslov", "Izveštaj o prodaji - Embedded Universe");

        JasperPrint jasperPrint = JasperFillManager.fillReport(reportStream, parameters, dataSource);

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=izvestaj_narudzbina.pdf");

        // 6. Slanje PDF-a u output stream
        JasperExportManager.exportReportToPdfStream(jasperPrint, response.getOutputStream());
    }

	public List<Order> getAllOrders() {
		// TODO Auto-generated method stub
		return orderRepo.findAll();
	}


	public Order getOrderById(Integer id) {
		// TODO Auto-generated method stub
		return orderRepo.findById(id).get();
	}
}