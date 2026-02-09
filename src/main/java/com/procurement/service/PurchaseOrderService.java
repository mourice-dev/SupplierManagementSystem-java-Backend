package com.procurement.service;

import com.procurement.dao.PurchaseOrderDAO;
import com.procurement.model.PurchaseOrder;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PurchaseOrderService {

    @Autowired
    private PurchaseOrderDAO dao;

    public List<PurchaseOrder> getAllOrders() {
        return dao.findAll();
    }

    public PurchaseOrder getOrderById(int id) {
        return dao.findById(id);
    }

    public void saveOrder(PurchaseOrder order) {
        dao.save(order);
    }

    public void deleteOrder(int id) {
        dao.deleteById(id);
    }
}
