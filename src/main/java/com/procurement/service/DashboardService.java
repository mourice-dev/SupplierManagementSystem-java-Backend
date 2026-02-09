package com.procurement.service;

import com.procurement.model.StatCard;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class DashboardService {

    @Autowired
    private SupplierService supplierService;

    @Autowired
    private PurchaseOrderService purchaseOrderService;

    @Autowired
    private ProcurementRequestService procurementRequestService;

    @Autowired
    private PaymentService paymentService;

    public List<StatCard> getStatCards() {
        List<StatCard> cards = new ArrayList<>();
        cards.add(new StatCard("Total Suppliers", String.valueOf(supplierService.getAllSuppliers().size()), "bi-people", "+5%"));
        cards.add(new StatCard("Purchase Orders", String.valueOf(purchaseOrderService.getAllOrders().size()), "bi-cart", "+12%"));
        cards.add(new StatCard("Pending Requests", String.valueOf(procurementRequestService.getAllRequests().size()), "bi-clock", "-3%"));
        cards.add(new StatCard("Total Payments", String.valueOf(paymentService.getAllPayments().size()), "bi-cash", "+8%"));
        return cards;
    }
}
