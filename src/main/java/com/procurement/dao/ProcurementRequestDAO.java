package com.procurement.dao;

import com.procurement.model.ProcurementRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class ProcurementRequestDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private final RowMapper<ProcurementRequest> requestRowMapper = (rs, rowNum) -> {
        ProcurementRequest r = new ProcurementRequest();
        r.setId(rs.getInt("id"));
        r.setRequestNumber(rs.getString("request_number"));
        r.setItemName(rs.getString("item_name"));
        r.setQuantity(rs.getInt("quantity"));
        r.setEstimatedCost(rs.getDouble("estimated_cost"));
        r.setDepartment(rs.getString("department"));
        r.setStatus(rs.getString("status"));
        r.setRequestDate(rs.getString("request_date"));
        r.setNotes(rs.getString("notes"));
        return r;
    };

    public List<ProcurementRequest> findAll() {
        return jdbcTemplate.query("SELECT * FROM procurement_requests ORDER BY id DESC", requestRowMapper);
    }

    public ProcurementRequest findById(int id) {
        try {
            return jdbcTemplate.queryForObject("SELECT * FROM procurement_requests WHERE id = ?", requestRowMapper, id);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    public void save(ProcurementRequest request) {
        if (request.getId() > 0) {
            jdbcTemplate.update(
                    "UPDATE procurement_requests SET request_number=?, item_name=?, quantity=?, estimated_cost=?, department=?, status=?, request_date=?, notes=? WHERE id=?",
                    request.getRequestNumber(), request.getItemName(), request.getQuantity(),
                    request.getEstimatedCost(), request.getDepartment(), request.getStatus(),
                    request.getRequestDate(), request.getNotes(), request.getId());
        } else {
            jdbcTemplate.update(
                    "INSERT INTO procurement_requests (request_number, item_name, quantity, estimated_cost, department, status, request_date, notes) VALUES (?, ?, ?, ?, ?, ?, ?, ?)",
                    request.getRequestNumber(), request.getItemName(), request.getQuantity(),
                    request.getEstimatedCost(), request.getDepartment(), request.getStatus(),
                    request.getRequestDate(), request.getNotes());
        }
    }

    public void deleteById(int id) {
        jdbcTemplate.update("DELETE FROM procurement_requests WHERE id = ?", id);
    }
}
