/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import Model.Usuario;
import Model.Configuracion;
import service.ConfiguracionService;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
/**
 *
 * @author josed
 */
@WebServlet("/configuracion")
public class ConfiguracionServlet extends HttpServlet {
    private ConfiguracionService configuracionService;
    
    @Override
    public void init() throws ServletException {
        configuracionService = new ConfiguracionService();
    }

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
   

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect("login");
            return;
        }
        
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        
        // Solo administradores pueden acceder
        if (!"ADMIN".equals(usuario.getTipo())) {
            response.sendRedirect("dashboard");
            return;
        }
        
        try {
            // Obtener configuración actual
            Configuracion config = configuracionService.obtenerConfiguracionActual();
            
            if (config != null) {
                request.setAttribute("configuracion", config);
            }
            
            request.getRequestDispatcher("/configuracion.jsp").forward(request, response);
            
        } catch (Exception e) {
            System.err.println("Error en ConfiguracionServlet: " + e.getMessage());
            request.setAttribute("error", "Error al cargar la configuración");
            request.getRequestDispatcher("/configuracion.jsp").forward(request, response);
        }
    }
    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect("login");
            return;
        }
        
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        
        if (!"ADMIN".equals(usuario.getTipo())) {
            response.sendRedirect("dashboard");
            return;
        }
        
        try {
            int maxPrestamos = Integer.parseInt(request.getParameter("maxPrestamos"));
            double moraDiaria = Double.parseDouble(request.getParameter("moraDiaria"));
            int diasPrestamo = Integer.parseInt(request.getParameter("diasPrestamo"));
            
            // Validaciones
            if (maxPrestamos <= 0 || maxPrestamos > 10) {
                throw new IllegalArgumentException("El máximo de préstamos debe estar entre 1 y 10");
            }
            
            if (moraDiaria < 0 || moraDiaria > 100) {
                throw new IllegalArgumentException("La mora diaria debe estar entre 0 y 100");
            }
            
            if (diasPrestamo <= 0 || diasPrestamo > 90) {
                throw new IllegalArgumentException("Los días de préstamo deben estar entre 1 y 90");
            }
            
            // Actualizar configuración
            boolean actualizado = configuracionService.actualizarConfiguracion(
                maxPrestamos, moraDiaria, diasPrestamo
            );
            
            if (actualizado) {
                request.setAttribute("mensaje", "Configuración actualizada exitosamente");
            } else {
                request.setAttribute("error", "Error al actualizar la configuración");
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Formato de número inválido");
        } catch (IllegalArgumentException e) {
            request.setAttribute("error", e.getMessage());
        } catch (Exception e) {
            System.err.println("Error en ConfiguracionServlet POST: " + e.getMessage());
            request.setAttribute("error", "Error al procesar la solicitud");
        }
        
        doGet(request, response);
    }
}

    