package com.carshowroom.model;

/**
 * Inventory status of a car in the showroom.
 */
public enum CarStatus {
    AVAILABLE("Available"),
    SOLD("Sold");

    private final String displayName;

    CarStatus(String displayName) {
        this.displayName = displayName;
    }

    public String getDisplayName() {
        return displayName;
    }
}
