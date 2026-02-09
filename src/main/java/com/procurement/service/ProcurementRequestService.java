package com.procurement.service;

import com.procurement.dao.ProcurementRequestDAO;
import com.procurement.model.ProcurementRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ProcurementRequestService {

    @Autowired
    private ProcurementRequestDAO dao;

    public List<ProcurementRequest> getAllRequests() {
        return dao.findAll();
    }

    public ProcurementRequest getRequestById(int id) {
        return dao.findById(id);
    }

    public void saveRequest(ProcurementRequest request) {
        dao.save(request);
    }

    public void deleteRequest(int id) {
        dao.deleteById(id);
    }
}
