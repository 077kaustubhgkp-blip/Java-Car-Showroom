package com.carshowroom.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * Registers the authentication interceptor for the customer and admin
 * protected URL spaces. Public pages (home, browse cars, login, register)
 * remain open.
 */
@Configuration
public class WebConfig implements WebMvcConfigurer {

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(new AuthInterceptor())
                .addPathPatterns("/admin/**", "/buy/**", "/my-orders/**", "/test-drive/**", "/my-test-drives/**");
    }
}
