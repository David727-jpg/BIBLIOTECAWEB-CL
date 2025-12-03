/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import Model.Usuario;
import Model.Prestamo;
import Model.Ejemplar;
import service.PrestamoService;
import service.EjemplarService;
import service.UsuarioService;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

/**
 *
 * @author josed
 */
@WebServlet("/prestamos")
public class PrestamosServlet extends HttpServlet {
    private PrestamoService prestamoService;
    private EjemplarService ejemplarService;
    private UsuarioService usuarioService;
    
    @Override
    public void init() throws ServletException {
        prestamoService = new PrestamoService();
        ejemplarService = new EjemplarService();
        usuarioService = new UsuarioService();
    }
    
   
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
        String action = request.getParameter("action");
        
        try {
            if ("nuevo".equals(action)) {
                mostrarFormularioNuevoPrestamo(request, response, usuario);
            } else if ("devolver".equals(action)) {
                mostrarFormularioDevolucion(request, response);
            } else if ("mis-prestamos".equals(action)) {
                listarMisPrestamos(request, response, usuario);
            } else {
                listarPrestamos(request, response, usuario);
            }
        } catch (Exception e) {
            System.err.println("Error en PrestamosServlet: " + e.getMessage());
            request.setAttribute("error", "Error al procesar la solicitud");
            listarPrestamos(request, response, usuario);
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
        String action = request.getParameter("action");
        
        try {
            if ("crear".equals(action)) {
                crearPrestamo(request, response, usuario);
            } else if ("devolver".equals(action)) {
                registrarDevolucion(request, response);
            }
        } catch (Exception e) {
            System.err.println("Error en PrestamosServlet POST: " + e.getMessage());
            request.setAttribute("error", "Error al procesar la solicitud");
            listarPrestamos(request, response, usuario);
        }
    }
    
    private void listarPrestamos(HttpServletRequest request, HttpServletResponse response, Usuario usuario) 
            throws ServletException, IOException {
        
        List<Prestamo> prestamos;
        
        if ("ADMIN".equals(usuario.getTipo())) {
            // Administrador ve todos los préstamos
            prestamos = prestamoService.listarPrestamosActivos();
        } else {
            // Profesor/Alumno solo ve sus préstamos
            prestamos = prestamoService.listarPrestamosPorUsuario(usuario.getId());
        }
        
        request.setAttribute("prestamos", prestamos);
        request.setAttribute("usuarioTipo", usuario.getTipo());
        request.getRequestDispatcher("/prestamos.jsp").forward(request, response);
    }
    
    private void listarMisPrestamos(HttpServletRequest request, HttpServletResponse response, Usuario usuario) 
            throws ServletException, IOException {
        
        List<Prestamo> misPrestamos = prestamoService.listarPrestamosPorUsuario(usuario.getId());
        request.setAttribute("prestamos", misPrestamos);
        request.setAttribute("soloMisPrestamos", true);
        request.getRequestDispatcher("/prestamos.jsp").forward(request, response);
    }
    
    private void mostrarFormularioNuevoPrestamo(HttpServletRequest request, HttpServletResponse response, Usuario usuario) 
            throws ServletException, IOException {
        
        // Obtener ejemplares disponibles
        List<Ejemplar> ejemplaresDisponibles = ejemplarService.buscarEjemplaresDisponibles();
        request.setAttribute("ejemplaresDisponibles", ejemplaresDisponibles);
        
        // Si es admin, obtener lista de usuarios
        if ("ADMIN".equals(usuario.getTipo())) {
            List<Usuario> usuarios = usuarioService.listarTodosUsuarios();
            request.setAttribute("usuarios", usuarios);
        }
        
        request.setAttribute("mostrarFormulario", true);
        listarPrestamos(request, response, usuario);
    }
    
    private void crearPrestamo(HttpServletRequest request, HttpServletResponse response, Usuario usuario) 
            throws ServletException, IOException {
        
        int usuarioId;
        int ejemplarId = Integer.parseInt(request.getParameter("ejemplarId"));
        
        // Si es admin, puede hacer préstamo a cualquier usuario
        if ("ADMIN".equals(usuario.getTipo()) && request.getParameter("usuarioId") != null) {
            usuarioId = Integer.parseInt(request.getParameter("usuarioId"));
        } else {
            // Profesor/Alumno solo puede hacer préstamos para sí mismo
            usuarioId = usuario.getId();
        }
        
        // Validar que el usuario no tenga mora
        Usuario usuarioPrestamo = usuarioService.buscarUsuarioPorId(usuarioId);
        if (usuarioPrestamo != null && usuarioPrestamo.getMora() > 0) {
            request.setAttribute("error", "El usuario tiene mora pendiente de $" + usuarioPrestamo.getMora());
            mostrarFormularioNuevoPrestamo(request, response, usuario);
            return;
        }
        
        // Realizar préstamo
        if (prestamoService.realizarPrestamo(usuarioId, ejemplarId)) {
            request.setAttribute("mensaje", "Préstamo realizado exitosamente");
        } else {
            request.setAttribute("error", "Error al realizar el préstamo. Verifique disponibilidad y límites.");
        }
        
        listarPrestamos(request, response, usuario);
    }
    
    private void mostrarFormularioDevolucion(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int prestamoId = Integer.parseInt(request.getParameter("id"));
        Prestamo prestamo = prestamoService.listarPrestamosActivos()
            .stream()
            .filter(p -> p.getId() == prestamoId)
            .findFirst()
            .orElse(null);
        
        if (prestamo != null) {
            double moraCalculada = prestamoService.calcularMora(prestamo);
            request.setAttribute("prestamoDevolver", prestamo);
            request.setAttribute("moraCalculada", moraCalculada);
        }
        
        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        listarPrestamos(request, response, usuario);
    }
    
    private void registrarDevolucion(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int prestamoId = Integer.parseInt(request.getParameter("prestamoId"));
        
        if (prestamoService.registrarDevolucion(prestamoId)) {
            request.setAttribute("mensaje", "Devolución registrada exitosamente");
        } else {
            request.setAttribute("error", "Error al registrar la devolución");
        }
        
        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        listarPrestamos(request, response, usuario);
    }
}
    
