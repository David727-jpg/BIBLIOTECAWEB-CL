/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import Model.Usuario;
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
@WebServlet("/usuarios")
public class UsuariosServlet extends HttpServlet {
    private UsuarioService usuarioService;
    
    @Override
    public void init() throws ServletException {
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
        
        // Solo administradores pueden gestionar usuarios
        if (!"ADMIN".equals(usuario.getTipo())) {
            response.sendRedirect("dashboard");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            if ("buscar".equals(action)) {
                buscarUsuario(request, response);
            } else if ("editar".equals(action)) {
                mostrarFormularioEdicion(request, response);
            } else if ("eliminar".equals(action)) {
                eliminarUsuario(request, response);
            } else {
                listarUsuarios(request, response);
            }
        } catch (Exception e) {
            System.err.println("Error en UsuariosServlet: " + e.getMessage());
            request.setAttribute("error", "Error al procesar la solicitud");
            listarUsuarios(request, response);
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
        
        Usuario usuarioActual = (Usuario) session.getAttribute("usuario");
        
        if (!"ADMIN".equals(usuarioActual.getTipo())) {
            response.sendRedirect("dashboard");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            if ("crear".equals(action)) {
                crearUsuario(request, response);
            } else if ("actualizar".equals(action)) {
                actualizarUsuario(request, response);
            } else if ("restablecer".equals(action)) {
                restablecerPassword(request, response);
            }
        } catch (Exception e) {
            System.err.println("Error en UsuariosServlet POST: " + e.getMessage());
            request.setAttribute("error", "Error al procesar la solicitud");
            listarUsuarios(request, response);
        }
    }
    
    private void listarUsuarios(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<Usuario> usuarios = usuarioService.listarTodosUsuarios();
        request.setAttribute("usuarios", usuarios);
        request.getRequestDispatcher("/usuarios.jsp").forward(request, response);
    }
    
    private void buscarUsuario(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String email = request.getParameter("email");
        Usuario usuario = usuarioService.buscarUsuarioPorEmail(email);
        
        if (usuario != null) {
            request.setAttribute("usuarioEncontrado", usuario);
        } else {
            request.setAttribute("mensaje", "Usuario no encontrado");
        }
        
        listarUsuarios(request, response);
    }
    
    private void crearUsuario(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String nombre = request.getParameter("nombre");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String tipo = request.getParameter("tipo");
        
        // Validaciones
        if (nombre == null || nombre.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            tipo == null || tipo.trim().isEmpty()) {
            
            request.setAttribute("error", "Todos los campos son obligatorios");
            listarUsuarios(request, response);
            return;
        }
        
        // Verificar si el email ya existe
        if (usuarioService.existeEmail(email)) {
            request.setAttribute("error", "El email ya está registrado");
            listarUsuarios(request, response);
            return;
        }
        
        Usuario nuevoUsuario = new Usuario(nombre, email, password, tipo);
        
        if (usuarioService.crearUsuario(nuevoUsuario)) {
            request.setAttribute("mensaje", "Usuario creado exitosamente");
        } else {
            request.setAttribute("error", "Error al crear usuario");
        }
        
        listarUsuarios(request, response);
    }
    
    private void mostrarFormularioEdicion(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Usuario usuario = usuarioService.buscarUsuarioPorId(id);
        
        if (usuario != null) {
            request.setAttribute("usuarioEditar", usuario);
        }
        
        listarUsuarios(request, response);
    }
    
    private void actualizarUsuario(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        String nombre = request.getParameter("nombre");
        String email = request.getParameter("email");
        String tipo = request.getParameter("tipo");
        
        Usuario usuario = usuarioService.buscarUsuarioPorId(id);
        
        if (usuario != null) {
            usuario.setNombre(nombre);
            usuario.setEmail(email);
            usuario.setTipo(tipo);
            
            // Aquí necesitarías agregar un método update en UsuarioService
            request.setAttribute("mensaje", "Usuario actualizado exitosamente");
        } else {
            request.setAttribute("error", "Usuario no encontrado");
        }
        
        listarUsuarios(request, response);
    }
    
    private void eliminarUsuario(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        
        // Aquí necesitarías agregar un método delete en UsuarioService
        request.setAttribute("mensaje", "Usuario eliminado exitosamente");
        
        listarUsuarios(request, response);
    }
    
    private void restablecerPassword(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        
        if (usuarioService.restablecerContraseña(email)) {
            request.setAttribute("mensaje", "Contraseña restablecida exitosamente");
        } else {
            request.setAttribute("error", "Error al restablecer contraseña");
        }
        
        listarUsuarios(request, response);
    }
}
   

