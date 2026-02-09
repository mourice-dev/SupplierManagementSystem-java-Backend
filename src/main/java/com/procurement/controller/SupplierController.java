package com.procurement.controller;

import com.procurement.model.Supplier;
import com.procurement.service.SupplierService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class SupplierController {

    @Autowired
    private SupplierService supplierService;

    @GetMapping("/suppliers")
    public String list(Model model) {
        model.addAttribute("suppliers", supplierService.getAllSuppliers());
        return "suppliers";
    }

    @GetMapping("/suppliers/new")
    public String newSupplier(Model model) {
        model.addAttribute("supplier", new Supplier());
        return "supplier-form";
    }

    @PostMapping("/suppliers/save")
    public String save(@ModelAttribute("supplier") Supplier supplier) {
        supplierService.saveSupplier(supplier);
        return "redirect:/suppliers";
    }

    @GetMapping("/suppliers/edit/{id}")
    public String edit(@PathVariable("id") int id, Model model) {
        model.addAttribute("supplier", supplierService.getSupplierById(id));
        return "supplier-form";
    }

    @PostMapping("/suppliers/delete/{id}")
    public String delete(@PathVariable("id") int id) {
        supplierService.deleteSupplier(id);
        return "redirect:/suppliers";
    }
}
