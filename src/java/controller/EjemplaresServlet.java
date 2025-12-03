/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import Model.Usuario;
import Model.Ejemplar;
import service.EjemplarService;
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
@WebServlet("/ejemplares")
public class EjemplaresServlet extends HttpServlet {
    private EjemplarService ejemplarService;
    
    @Override
    public void init() throws ServletException {
        ejemplarService = new EjemplarService();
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
        String action = request.getParameter("action");
        
        try {
            if ("buscar".equals(action)) {
                buscarEjemplares(request, response);
            } else if ("disponibles".equals(action)) {
                listarDisponibles(request, response);
            } else if ("detalle".equals(action)) {
                mostrarDetalle(request, response);
            } else {
                listarEjemplares(request, response);
            }
        } catch (Exception e) {
            System.err.println("Error en EjemplaresServlet: " + e.getMessage());
            request.setAttribute("error", "Error al procesar la solicitud");
            listarEjemplares(request, response);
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
        
        // Solo administradores pueden crear/editar ejemplares
        if (!"ADMIN".equals(usuario.getTipo())) {
            response.sendRedirect("dashboard");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            if ("crear".equals(action)) {
                crearEjemplar(request, response);
            } else if ("actualizar".equals(action)) {
                actualizarEjemplar(request, response);
            }
        } catch (Exception e) {
            System.err.println("Error en EjemplaresServlet POST: " + e.getMessage());
            request.setAttribute("error", "Error al procesar la solicitud");
            listarEjemplares(request, response);
        }
    }
    
    private void listarEjemplares(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<Ejemplar> ejemplares = ejemplarService.listarTodosEjemplares();
        request.setAttribute("ejemplares", ejemplares);
        
        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        request.setAttribute("esAdmin", "ADMIN".equals(usuario.getTipo()));
        
        request.getRequestDispatcher("/ejemplares.jsp").forward(request, response);
    }
    
    private void listarDisponibles(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<Ejemplar> ejemplares = ejemplarService.buscarEjemplaresDisponibles();
        request.setAttribute("ejemplares", ejemplares);
        request.setAttribute("soloDisponibles", true);
        
        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        request.setAttribute("esAdmin", "ADMIN".equals(usuario.getTipo()));
        
        request.getRequestDispatcher("/ejemplares.jsp").forward(request, response);
    }
    
    private void buscarEjemplares(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String criterioBusqueda = request.getParameter("criterio");
        String valorBusqueda = request.getParameter("valor");
        
        List<Ejemplar> resultados = null;
        
        if ("titulo".equals(criterioBusqueda)) {
            resultados = ejemplarService.buscarEjemplarPorTitulo(valorBusqueda);
        } else if ("autor".equals(criterioBusqueda)) {
            resultados = ejemplarService.buscarEjemplarPorAutor(valorBusqueda);
        }
        
        if (resultados != null && !resultados.isEmpty()) {
            request.setAttribute("ejemplares", resultados);
            request.setAttribute("mensaje", "Se encontraron " + resultados.size() + " resultado(s)");
        } else {
            request.setAttribute("ejemplares", ejemplarService.listarTodosEjemplares());
            request.setAttribute("mensaje", "No se encontraron resultados");
        }
        
        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        request.setAttribute("esAdmin", "ADMIN".equals(usuario.getTipo()));
        
        request.getRequestDispatcher("/ejemplares.jsp").forward(request, response);
    }
    
    private void mostrarDetalle(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        Ejemplar ejemplar = ejemplarService.buscarEjemplarPorId(id);
        
        if (ejemplar != null) {
            request.setAttribute("ejemplarDetalle", ejemplar);
        } else {
            request.setAttribute("error", "Ejemplar no encontrado");
        }
        
        listarEjemplares(request, response);
    }
    
    private void crearEjemplar(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String titulo = request.getParameter("titulo");
        String tipo = request.getParameter("tipo");
        String ubicacion = request.getParameter("ubicacion");
        int cantidadTotal = Integer.parseInt(request.getParameter("cantidadTotal"));
        int cantidadDisponible = Integer.parseInt(request.getParameter("cantidadDisponible"));
        
        Ejemplar nuevoEjemplar = new Ejemplar(titulo, tipo, ubicacion);
        nuevoEjemplar.setCantidadTotal(cantidadTotal);
        nuevoEjemplar.setCantidadDisponible(cantidadDisponible);
        
        // Campos específicos según el tipo
        if ("LIBRO".equals(tipo)) {
            nuevoEjemplar.setAutor(request.getParameter("autor"));
            nuevoEjemplar.setEditorial(request.getParameter("editorial"));
            nuevoEjemplar.setIsbn(request.getParameter("isbn"));
            String anioStr = request.getParameter("anio");
            if (anioStr != null && !anioStr.isEmpty()) {
                nuevoEjemplar.setAnio(Integer.parseInt(anioStr));
            }
        } else if ("REVISTA".equals(tipo)) {
            nuevoEjemplar.setNumeroRevista(request.getParameter("numeroRevista"));
            nuevoEjemplar.setPeridiocidad(request.getParameter("periodicidad"));
        } else if ("CD".equals(tipo)) {
            nuevoEjemplar.setArtista(request.getParameter("artista"));
            nuevoEjemplar.setDuracion(request.getParameter("duracion"));
        } else if ("TESIS".equals(tipo)) {
            nuevoEjemplar.setUniversidad(request.getParameter("universidad"));
            nuevoEjemplar.setCarrera(request.getParameter("carrera"));
        }
        
        if (ejemplarService.agregarEjemplar(nuevoEjemplar)) {
            request.setAttribute("mensaje", "Ejemplar creado exitosamente");
        } else {
            request.setAttribute("error", "Error al crear ejemplar");
        }
        
        listarEjemplares(request, response);
    }
    
    private void actualizarEjemplar(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        int cantidadTotal = Integer.parseInt(request.getParameter("cantidadTotal"));
        int cantidadDisponible = Integer.parseInt(request.getParameter("cantidadDisponible"));
        
        if (ejemplarService.actualizarCantidades(id, cantidadTotal, cantidadDisponible)) {
            request.setAttribute("mensaje", "Cantidades actualizadas exitosamente");
        } else {
            request.setAttribute("error", "Error al actualizar cantidades");
        }
        
        listarEjemplares(request, response);
    }
}

    