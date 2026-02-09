package com.procurement.controller;

import com.procurement.model.PurchaseOrder;
import com.procurement.service.PurchaseOrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class PurchaseOrderController {

    @Autowired
    private PurchaseOrderService orderService;

    @GetMapping("/orders")
    public String list(Model model) {
        model.addAttribute("orders", orderService.getAllOrders());
        return "orders";
    }

    @GetMapping("/orders/new")
    public String newOrder(Model model) {
        model.addAttribute("order", new PurchaseOrder());
        return "order-form";
    }

    @PostMapping("/orders/save")
    public String save(@ModelAttribute("order") PurchaseOrder order) {
        orderService.saveOrder(order);
        return "redirect:/orders";
    }

    @GetMapping("/orders/edit/{id}")
    public String edit(@PathVariable("id") int id, Model model) {
        model.addAttribute("order", orderService.getOrderById(id));
        return "order-form";
    }

    @PostMapping("/orders/delete/{id}")
    public String delete(@PathVariable("id") int id) {
        orderService.deleteOrder(id);
        return "redirect:/orders";
    }
}
