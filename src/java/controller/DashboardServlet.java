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
@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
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
        
        // Verificar autenticación
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect("login");
            return;

    }
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        String tipoUsuario = usuario.getTipo();

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
   try {
            // Obtener estadísticas según el tipo de usuario
            if ("ADMIN".equals(tipoUsuario)) {
                // Estadísticas para administrador
                List<Prestamo> prestamosActivos = prestamoService.listarPrestamosActivos();
                List<Ejemplar> ejemplaresDisponibles = ejemplarService.buscarEjemplaresDisponibles();
                List<Usuario> todosUsuarios = usuarioService.listarTodosUsuarios();
                
                request.setAttribute("totalPrestamosActivos", prestamosActivos.size());
                request.setAttribute("totalEjemplaresDisponibles", ejemplaresDisponibles.size());
                request.setAttribute("totalUsuarios", todosUsuarios.size());
                request.setAttribute("prestamosActivos", prestamosActivos);
                
            } else if ("PROFESOR".equals(tipoUsuario) || "ALUMNO".equals(tipoUsuario)) {
                // Estadísticas para profesor/alumno
                List<Prestamo> misPrestamos = prestamoService.listarPrestamosPorUsuario(usuario.getId());
                List<Ejemplar> ejemplaresDisponibles = ejemplarService.buscarEjemplaresDisponibles();
                
                long prestamosActivos = misPrestamos.stream()
                    .filter(p -> "ACTIVO".equals(p.getEstado()))
                    .count();
                
                request.setAttribute("misPrestamosActivos", prestamosActivos);
                request.setAttribute("misPrestamos", misPrestamos);
                request.setAttribute("totalEjemplaresDisponibles", ejemplaresDisponibles.size());
                request.setAttribute("moraPendiente", usuario.getMora());
            }
            
            // Atributos comunes
            request.setAttribute("usuarioNombre", usuario.getNombre());
            request.setAttribute("usuarioTipo", tipoUsuario);
            
            // Redirigir al JSP correspondiente
            request.getRequestDispatcher("/dashboard.jsp").forward(request, response);
            
        } catch (Exception e) {
            System.err.println("Error en DashboardServlet: " + e.getMessage());
            request.setAttribute("error", "Error al cargar el dashboard");
            request.getRequestDispatcher("/dashboard.jsp").forward(request, response);
        }
    }
}