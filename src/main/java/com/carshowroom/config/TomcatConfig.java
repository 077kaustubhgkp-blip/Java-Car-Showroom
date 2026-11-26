package com.carshowroom.config;

import com.carshowroom.CarShowroomApplication;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.web.embedded.tomcat.TomcatServletWebServerFactory;
import org.springframework.boot.web.server.WebServerFactoryCustomizer;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.io.File;
import java.io.IOException;
import java.net.ServerSocket;

/**
 * Two jobs (both make the project "just run" for students):
 *
 * 1. JSP location - Embedded Tomcat resolves JSPs relative to its
 *    "document root". By default Spring Boot only looks for
 *    src/main/webapp in the CURRENT working directory, so starting the
 *    app from another folder (common in VS Code) breaks every page with
 *    a Whitelabel 404. This configuration searches several sensible
 *    locations for the webapp folder and sets it explicitly.
 *
 * 2. Port conflict - if the configured port (default 8080) is already
 *    used (e.g. a previous run that is still open), the app
 *    automatically moves to the next free port (8081, 8082, ...) instead
 *    of failing with "Port 8080 was already in use".
 */
@Configuration
public class TomcatConfig {

    /** How many ports to try, starting from the configured port. */
    private static final int MAX_PORT_ATTEMPTS = 20;

    @Value("${server.port:8080}")
    private int configuredPort;

    @Bean
    public TomcatServletWebServerFactory webServerFactory() {
        TomcatServletWebServerFactory factory = new TomcatServletWebServerFactory();

        // --- 1. JSP document root ---
        File webapp = locateWebapp();
        if (webapp != null) {
            factory.setDocumentRoot(webapp);
        }
        return factory;
    }

    /**
     * --- 2. automatic port fallback ---
     * Customizer beans without an @Order are applied AFTER Spring Boot's
     * own server.port customizer, so this port wins.
     */
    @Bean
    public WebServerFactoryCustomizer<TomcatServletWebServerFactory> portFallbackCustomizer() {
        return factory -> {
            if (configuredPort != 0) {          // port 0 = random port, keep as-is
                int port = findFreePort(configuredPort);
                if (port != configuredPort) {
                    System.out.println("[PrimeMotors] Port " + configuredPort
                            + " was already in use - using port " + port + " instead.");
                    System.out.println("[PrimeMotors] Open the app on http://localhost:" + port);
                }
                factory.setPort(port);
            }
        };
    }

    /** Returns the first free port starting at startPort (tries 20 ports). */
    private int findFreePort(int startPort) {
        for (int i = 0; i < MAX_PORT_ATTEMPTS; i++) {
            int port = startPort + i;
            if (isPortFree(port)) {
                return port;
            }
        }
        return startPort;   // nothing free - let Tomcat show the usual clear error
    }

    /** Checks whether a TCP port can be bound (i.e. is free). */
    private boolean isPortFree(int port) {
        try (ServerSocket socket = new ServerSocket(port)) {
            socket.setReuseAddress(true);
            return true;
        } catch (IOException e) {
            return false;
        }
    }

    /**
     * Finds the folder that contains the JSP root (WEB-INF/jsp), trying:
     *  1. common relative paths (project root, parent, zip extraction layouts)
     *  2. walking up from the location of the compiled classes / jar
     */
    private File locateWebapp() {
        String[] candidates = {
                "src/main/webapp",
                "OnlineCarShowroom/src/main/webapp",
                "online-car-showroom/src/main/webapp",
                "car-showroom/src/main/webapp",
                "../OnlineCarShowroom/src/main/webapp",
                "../online-car-showroom/src/main/webapp",
                "../car-showroom/src/main/webapp",
                "../src/main/webapp"
        };
        for (String candidate : candidates) {
            File dir = new File(candidate);
            if (jspRootExists(dir)) {
                return dir.getAbsoluteFile();
            }
        }

        // Fallback: start from where the application classes live
        // (target/classes, bin, or the jar) and walk upwards.
        try {
            File location = new File(CarShowroomApplication.class
                    .getProtectionDomain().getCodeSource().getLocation().toURI());
            File dir = location.isFile() ? location.getParentFile() : location;
            for (int i = 0; i < 5 && dir != null; i++) {
                File candidate = new File(dir, "src/main/webapp");
                if (jspRootExists(candidate)) {
                    return candidate.getAbsoluteFile();
                }
                dir = dir.getParentFile();
            }
        } catch (Exception ignored) {
            // fall through - default Tomcat behaviour applies
        }
        return null;
    }

    /** The webapp root must contain the JSP folders used by the view resolver. */
    private boolean jspRootExists(File webappDir) {
        return new File(webappDir, "WEB-INF/jsp").isDirectory()
                || new File(webappDir, "WEB-INF/views").isDirectory();
    }
}
