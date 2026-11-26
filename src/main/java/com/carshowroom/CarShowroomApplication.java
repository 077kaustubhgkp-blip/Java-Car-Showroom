package com.carshowroom;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.boot.web.context.WebServerApplicationContext;
import org.springframework.context.ApplicationListener;

/**
 * Entry point of the Online Car Showroom application.
 * Spring Boot auto-configuration bootstraps the embedded Tomcat server,
 * Hibernate/JPA, validation and the Spring MVC stack.
 *
 * AJP Workshop (BCSE0556) - Project ID 48.
 */
@SpringBootApplication
public class CarShowroomApplication {

    public static void main(String[] args) {
        SpringApplication app = new SpringApplication(CarShowroomApplication.class);

        // Prints the REAL address after startup (the port may change
        // automatically if 8080 was already in use - see TomcatConfig).
        app.addListeners((ApplicationListener<ApplicationReadyEvent>) event -> {
            int port = (event.getApplicationContext() instanceof WebServerApplicationContext webCtx)
                    ? webCtx.getWebServer().getPort() : 8080;
            System.out.println("\n==========================================================");
            System.out.println("   PRIMEMOTORS - ONLINE CAR SHOWROOM");
            System.out.println("   Open the app  ->  http://localhost:" + port);
            System.out.println("   Admin login   ->  admin@primemotors.com / admin123");
            System.out.println("==========================================================\n");
        });

        app.run(args);
    }
}
