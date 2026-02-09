package com.procurement.service;

import com.procurement.dao.SupplierDAO;
import com.procurement.model.Supplier;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class SupplierService {

    @Autowired
    private SupplierDAO dao;

    public List<Supplier> getAllSuppliers() {
        return dao.findAll();
    }

    public Supplier getSupplierById(int id) {
        return dao.findById(id);
    }

    public void saveSupplier(Supplier supplier) {
        dao.save(supplier);
    }

    public void deleteSupplier(int id) {
        dao.deleteById(id);
    }
}
