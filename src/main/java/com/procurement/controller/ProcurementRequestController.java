package com.procurement.controller;

import com.procurement.model.ProcurementRequest;
import com.procurement.service.ProcurementRequestService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class ProcurementRequestController {

    @Autowired
    private ProcurementRequestService requestService;

    @GetMapping("/requests")
    public String list(Model model) {
        model.addAttribute("requests", requestService.getAllRequests());
        return "requests";
    }

    @GetMapping("/requests/new")
    public String newRequest(Model model) {
        model.addAttribute("procurementRequest", new ProcurementRequest());
        return "request-form";
    }

    @PostMapping("/requests/save")
    public String save(@ModelAttribute("procurementRequest") ProcurementRequest request) {
        requestService.saveRequest(request);
        return "redirect:/requests";
    }

    @GetMapping("/requests/edit/{id}")
    public String edit(@PathVariable("id") int id, Model model) {
        model.addAttribute("procurementRequest", requestService.getRequestById(id));
        return "request-form";
    }

    @PostMapping("/requests/delete/{id}")
    public String delete(@PathVariable("id") int id) {
        requestService.deleteRequest(id);
        return "redirect:/requests";
    }
}
