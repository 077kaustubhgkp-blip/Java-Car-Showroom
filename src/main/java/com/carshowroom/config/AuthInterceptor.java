package com.carshowroom.config;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.web.servlet.HandlerInterceptor;

/**
 * Session-based authentication and authorization interceptor.
 *
 * - Any request under the protected paths requires a logged-in user.
 * - Paths under /admin/** additionally require the ADMIN role
 *   (role-based access control).
 */
public class AuthInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
            throws Exception {

        HttpSession session = request.getSession();
        Long userId = (Long) session.getAttribute("userId");
        String role = (String) session.getAttribute("userRole");
        String uri = request.getRequestURI();

        // 1. User must be logged in
        if (userId == null) {
            response.sendRedirect(request.getContextPath() + "/login?msg=Please login to continue");
            return false;
        }

        // 2. Admin area is restricted to ADMIN users only
        if (uri.startsWith("/admin") && !"ADMIN".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/cars?error=Admin access is required for that page");
            return false;
        }

        return true;
    }
}
