/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;


/**
 *
 * @author josed
 */
@WebFilter("/*")
public class AuthenticationFilter implements Filter {
    
    private static final String[] PUBLIC_URLS = {
        "/",
        "/index.jsp",
        "/login",
        "/login.jsp",
        "/catalogo-publico",
        "/error-404.jsp",
        "/error-500.jsp",
        "/css/",
        "/js/",
        "/images/"
    };
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        System.out.println(" AuthenticationFilter inicializado");
    }
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) 
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        
        String requestURI = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();
        String path = requestURI.substring(contextPath.length());
        
        // Verificar si es una URL pública
        boolean isPublicURL = isPublicURL(path);
        
        if (isPublicURL) {
            // Permitir acceso a URLs públicas
            chain.doFilter(request, response);
            return;
        }
        
        // Verificar si hay sesión activa
        HttpSession session = httpRequest.getSession(false);
        boolean isLoggedIn = (session != null && session.getAttribute("usuario") != null);
        
        if (isLoggedIn) {
            // Usuario autenticado, permitir acceso
            chain.doFilter(request, response);
        } else {
            // Usuario no autenticado, redirigir al login
            System.out.println(" Acceso denegado a: " + path + " - Redirigiendo a login");
            httpResponse.sendRedirect(contextPath + "/login");
        }
    }
    
    @Override
    public void destroy() {
        System.out.println(" AuthenticationFilter destruido");
    }
    
    private boolean isPublicURL(String path) {
        // Raíz del contexto
        if (path.equals("/") || path.isEmpty()) {
            return true;
        }
        
        // Verificar contra URLs públicas
        for (String publicURL : PUBLIC_URLS) {
            if (path.startsWith(publicURL)) {
                return true;
            }
        }
        
        return false;
    }
}