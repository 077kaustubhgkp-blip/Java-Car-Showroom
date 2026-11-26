package com.carshowroom.dto;

import com.carshowroom.model.PaymentMethod;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;

/**
 * Data Transfer Object for the car purchase (checkout) form.
 * Keeps entity-level concerns (car, customer, totals) out of the web layer
 * and validates only the fields the customer actually fills in.
 */
public class CheckoutForm {

    @NotBlank(message = "Name is required")
    @Size(min = 3, max = 60, message = "Name must be between 3 and 60 characters")
    private String customerName;

    @NotBlank(message = "Mobile number is required")
    @Pattern(regexp = "[6-9][0-9]{9}", message = "Enter a valid 10-digit mobile number")
    private String customerPhone;

    @NotBlank(message = "Delivery address is required")
    @Size(min = 10, max = 250, message = "Address must be between 10 and 250 characters")
    private String address;

    @NotNull(message = "Select a payment method")
    private PaymentMethod paymentMethod;

    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }
    public String getCustomerPhone() { return customerPhone; }
    public void setCustomerPhone(String customerPhone) { this.customerPhone = customerPhone; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    public PaymentMethod getPaymentMethod() { return paymentMethod; }
    public void setPaymentMethod(PaymentMethod paymentMethod) { this.paymentMethod = paymentMethod; }
}
