package com.procurement.dao;

import com.procurement.model.Payment;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class PaymentDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private final RowMapper<Payment> paymentRowMapper = (rs, rowNum) -> {
        Payment p = new Payment();
        p.setId(rs.getInt("id"));
        p.setPaymentNumber(rs.getString("payment_number"));
        p.setSupplierName(rs.getString("supplier_name"));
        p.setAmount(rs.getDouble("amount"));
        p.setPaymentDate(rs.getString("payment_date"));
        p.setMethod(rs.getString("payment_method"));
        p.setStatus(rs.getString("status"));
        return p;
    };

    public List<Payment> findAll() {
        return jdbcTemplate.query("SELECT * FROM payments ORDER BY id DESC", paymentRowMapper);
    }

    public Payment findById(int id) {
        try {
            return jdbcTemplate.queryForObject("SELECT * FROM payments WHERE id = ?", paymentRowMapper, id);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    public void save(Payment payment) {
        if (payment.getId() > 0) {
            jdbcTemplate.update(
                    "UPDATE payments SET payment_number=?, supplier_name=?, amount=?, payment_date=?, payment_method=?, status=? WHERE id=?",
                    payment.getPaymentNumber(), payment.getSupplierName(), payment.getAmount(),
                    payment.getPaymentDate(), payment.getMethod(), payment.getStatus(), payment.getId());
        } else {
            jdbcTemplate.update(
                    "INSERT INTO payments (payment_number, supplier_name, amount, payment_date, payment_method, status) VALUES (?, ?, ?, ?, ?, ?)",
                    payment.getPaymentNumber(), payment.getSupplierName(), payment.getAmount(),
                    payment.getPaymentDate(), payment.getMethod(), payment.getStatus());
        }
    }

    public void deleteById(int id) {
        jdbcTemplate.update("DELETE FROM payments WHERE id = ?", id);
    }
}
