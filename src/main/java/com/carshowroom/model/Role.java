package com.carshowroom.model;

/**
 * Roles supported by the system - used for role-based access control.
 */
public enum Role {
    ADMIN("Admin"),
    CUSTOMER("Customer");

    private final String displayName;

    Role(String displayName) {
        this.displayName = displayName;
    }

    public String getDisplayName() {
        return displayName;
    }
}
