package com.carshowroom.model;

/**
 * Payment choices offered while placing an order.
 */
public enum PaymentMethod {
    UPI("UPI"),
    CARD("Card"),
    CASH("Cash");

    private final String displayName;

    PaymentMethod(String displayName) {
        this.displayName = displayName;
    }

    public String getDisplayName() {
        return displayName;
    }
}
