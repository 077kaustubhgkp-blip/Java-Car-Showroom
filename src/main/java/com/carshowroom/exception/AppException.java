package com.carshowroom.exception;

/**
 * Application-level business exception.
 * Thrown by services when a business rule is violated (e.g. buying an
 * already sold car, duplicate email). The global exception handler renders
 * its message on a friendly error page.
 */
public class AppException extends RuntimeException {

    public AppException(String message) {
        super(message);
    }
}
