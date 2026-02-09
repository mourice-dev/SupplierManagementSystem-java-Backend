package com.procurement.controller;

import com.procurement.model.Payment;
import com.procurement.service.PaymentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class PaymentController {

    @Autowired
    private PaymentService paymentService;

    @GetMapping("/payments")
    public String list(Model model) {
        model.addAttribute("payments", paymentService.getAllPayments());
        return "payments";
    }

    @GetMapping("/payments/new")
    public String newPayment(Model model) {
        model.addAttribute("payment", new Payment());
        return "payment-form";
    }

    @PostMapping("/payments/save")
    public String save(@ModelAttribute("payment") Payment payment) {
        paymentService.savePayment(payment);
        return "redirect:/payments";
    }

    @GetMapping("/payments/edit/{id}")
    public String edit(@PathVariable("id") int id, Model model) {
        model.addAttribute("payment", paymentService.getPaymentById(id));
        return "payment-form";
    }

    @PostMapping("/payments/delete/{id}")
    public String delete(@PathVariable("id") int id) {
        paymentService.deletePayment(id);
        return "redirect:/payments";
    }
}
