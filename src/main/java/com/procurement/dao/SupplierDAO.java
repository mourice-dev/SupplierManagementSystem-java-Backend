package com.procurement.dao;

import com.procurement.model.Supplier;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class SupplierDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private final RowMapper<Supplier> supplierRowMapper = (rs, rowNum) -> {
        Supplier s = new Supplier();
        s.setId(rs.getInt("id"));
        s.setName(rs.getString("name"));
        s.setContactPerson(rs.getString("contact_person"));
        s.setEmail(rs.getString("email"));
        s.setPhone(rs.getString("phone"));
        s.setAddress(rs.getString("address"));
        s.setStatus(rs.getString("status"));
        return s;
    };

    public List<Supplier> findAll() {
        return jdbcTemplate.query("SELECT * FROM suppliers ORDER BY id DESC", supplierRowMapper);
    }

    public Supplier findById(int id) {
        try {
            return jdbcTemplate.queryForObject("SELECT * FROM suppliers WHERE id = ?", supplierRowMapper, id);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    public void save(Supplier supplier) {
        if (supplier.getId() > 0) {
            jdbcTemplate.update(
                "UPDATE suppliers SET name=?, contact_person=?, email=?, phone=?, address=?, status=? WHERE id=?",
                supplier.getName(), supplier.getContactPerson(), supplier.getEmail(),
                supplier.getPhone(), supplier.getAddress(), supplier.getStatus(), supplier.getId());
        } else {
            jdbcTemplate.update(
                "INSERT INTO suppliers (name, contact_person, email, phone, address, status) VALUES (?, ?, ?, ?, ?, ?)",
                supplier.getName(), supplier.getContactPerson(), supplier.getEmail(),
                supplier.getPhone(), supplier.getAddress(), supplier.getStatus());
        }
    }

    public void deleteById(int id) {
        jdbcTemplate.update("DELETE FROM suppliers WHERE id = ?", id);
    }
}
