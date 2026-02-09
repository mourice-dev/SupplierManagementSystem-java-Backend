package com.procurement.model;

public class Payment {
    private int id;
    private String paymentNumber;
    private String supplierName;
    private double amount;
    private String paymentDate;
    private String method;
    private String status;

    public Payment() {}

    public Payment(int id, String paymentNumber, String supplierName, double amount, String paymentDate, String method, String status) {
        this.id = id;
        this.paymentNumber = paymentNumber;
        this.supplierName = supplierName;
        this.amount = amount;
        this.paymentDate = paymentDate;
        this.method = method;
        this.status = status;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getPaymentNumber() { return paymentNumber; }
    public void setPaymentNumber(String paymentNumber) { this.paymentNumber = paymentNumber; }
    public String getSupplierName() { return supplierName; }
    public void setSupplierName(String supplierName) { this.supplierName = supplierName; }
    public double getAmount() { return amount; }
    public void setAmount(double amount) { this.amount = amount; }
    public String getPaymentDate() { return paymentDate; }
    public void setPaymentDate(String paymentDate) { this.paymentDate = paymentDate; }
    public String getMethod() { return method; }
    public void setMethod(String method) { this.method = method; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
