package com.procurement.dao;

import com.procurement.model.PurchaseOrder;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class PurchaseOrderDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private final RowMapper<PurchaseOrder> orderRowMapper = (rs, rowNum) -> {
        PurchaseOrder o = new PurchaseOrder();
        o.setId(rs.getInt("id"));
        o.setOrderNumber(rs.getString("order_number"));
        o.setSupplierName(rs.getString("supplier_name"));
        o.setItemDescription(rs.getString("item_description"));
        o.setQuantity(rs.getInt("quantity"));
        o.setUnitPrice(rs.getDouble("unit_price"));
        o.setTotalAmount(rs.getDouble("total_amount"));
        o.setStatus(rs.getString("status"));
        o.setOrderDate(rs.getString("order_date"));
        o.setDeliveryDate(rs.getString("delivery_date"));
        return o;
    };

    public List<PurchaseOrder> findAll() {
        return jdbcTemplate.query("SELECT * FROM purchase_orders ORDER BY id DESC", orderRowMapper);
    }

    public PurchaseOrder findById(int id) {
        try {
            return jdbcTemplate.queryForObject("SELECT * FROM purchase_orders WHERE id = ?", orderRowMapper, id);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    public void save(PurchaseOrder order) {
        if (order.getId() > 0) {
            jdbcTemplate.update(
                    "UPDATE purchase_orders SET order_number=?, supplier_name=?, item_description=?, quantity=?, unit_price=?, total_amount=?, status=?, order_date=?, delivery_date=? WHERE id=?",
                    order.getOrderNumber(), order.getSupplierName(), order.getItemDescription(),
                    order.getQuantity(), order.getUnitPrice(), order.getTotalAmount(),
                    order.getStatus(), order.getOrderDate(), order.getDeliveryDate(), order.getId());
        } else {
            jdbcTemplate.update(
                    "INSERT INTO purchase_orders (order_number, supplier_name, item_description, quantity, unit_price, total_amount, status, order_date, delivery_date) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)",
                    order.getOrderNumber(), order.getSupplierName(), order.getItemDescription(),
                    order.getQuantity(), order.getUnitPrice(), order.getTotalAmount(),
                    order.getStatus(), order.getOrderDate(), order.getDeliveryDate());
        }
    }

    public void deleteById(int id) {
        jdbcTemplate.update("DELETE FROM purchase_orders WHERE id = ?", id);
    }
}
