package com.spring.controller;

import com.spring.entity.Payment;
import com.spring.service.PaymentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/payment")
public class PaymentController {

    @Autowired
    private PaymentService paymentService;

  
    @GetMapping("/details/{appointmentId}")
    public String paymentDetails(@PathVariable int appointmentId, Model model) {
        Payment payment = paymentService.findByAppointmentId(appointmentId);
        model.addAttribute("payment", payment);
        return "paymentDetails";
    }

    
}
