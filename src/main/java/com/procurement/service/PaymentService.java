package com.procurement.service;

import com.procurement.dao.PaymentDAO;
import com.procurement.model.Payment;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PaymentService {

    @Autowired
    private PaymentDAO dao;

    public List<Payment> getAllPayments() {
        return dao.findAll();
    }

    public Payment getPaymentById(int id) {
        return dao.findById(id);
    }

    public void savePayment(Payment payment) {
        dao.save(payment);
    }

    public void deletePayment(int id) {
        dao.deleteById(id);
    }
}
