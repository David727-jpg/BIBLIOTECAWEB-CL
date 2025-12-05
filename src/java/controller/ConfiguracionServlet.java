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

@WebServlet("/configuracion")
public class ConfiguracionServlet extends HttpServlet {
    
    private ConfiguracionService configuracionService;
    
    @Override
    public void init() throws ServletException {
        try {
            configuracionService = new ConfiguracionService();
            System.out.println(" ConfiguracionServlet inicializado correctamente");
        } catch (Exception e) {
            System.err.println(" Error al inicializar ConfiguracionServlet: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println(" GET request a /configuracion");
        
        // Verificar sesión
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            System.out.println(" Usuario no autenticado");
            response.sendRedirect("login");
            return;
        }
        
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        System.out.println(" Usuario: " + usuario.getNombre() + " - Tipo: " + usuario.getTipo());
        
        // Solo admin puede acceder
        if (!"ADMIN".equals(usuario.getTipo())) {
            System.out.println(" Usuario no es ADMIN");
            response.sendRedirect("dashboard");
            return;
        }
        
        try {
            // Obtener configuración
            Configuracion config = configuracionService.obtenerConfiguracionActual();
            
            if (config != null) {
                System.out.println(" Configuración obtenida: " + 
                    "MaxPrestamos=" + config.getPrestamosMaximos() + 
                    ", Mora=" + config.getMoraDiaria() + 
                    ", Dias=" + config.getDiasPrestamo());
                request.setAttribute("configuracion", config);
            } else {
                System.out.println(" No se pudo obtener configuración");
                request.setAttribute("error", "No se pudo cargar la configuración");
            }
            
            // Forward a JSP
            System.out.println(" Forwarding a configuracion.jsp");
            request.getRequestDispatcher("/configuracion.jsp").forward(request, response);
            
        } catch (Exception e) {
            System.err.println(" Error en ConfiguracionServlet doGet: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Error al cargar la configuración: " + e.getMessage());
            request.getRequestDispatcher("/configuracion.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("📥 POST request a /configuracion");
        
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
            // Obtener parámetros
            String maxPrestamosStr = request.getParameter("maxPrestamos");
            String moraDiariaStr = request.getParameter("moraDiaria");
            String diasPrestamoStr = request.getParameter("diasPrestamo");
            
            System.out.println(" Parámetros recibidos: " + 
                "maxPrestamos=" + maxPrestamosStr + 
                ", moraDiaria=" + moraDiariaStr + 
                ", diasPrestamo=" + diasPrestamoStr);
            
            int maxPrestamos = Integer.parseInt(maxPrestamosStr);
            double moraDiaria = Double.parseDouble(moraDiariaStr);
            int diasPrestamo = Integer.parseInt(diasPrestamoStr);
            
            // Validaciones
            if (maxPrestamos <= 0 || maxPrestamos > 10) {
                throw new IllegalArgumentException("Máximo de préstamos debe estar entre 1 y 10");
            }
            if (moraDiaria < 0 || moraDiaria > 100) {
                throw new IllegalArgumentException("Mora diaria debe estar entre 0 y 100");
            }
            if (diasPrestamo <= 0 || diasPrestamo > 90) {
                throw new IllegalArgumentException("Días de préstamo debe estar entre 1 y 90");
            }
            
            // Actualizar
            boolean actualizado = configuracionService.actualizarConfiguracion(
                maxPrestamos, moraDiaria, diasPrestamo
            );
            
            if (actualizado) {
                System.out.println(" Configuración actualizada correctamente");
                request.setAttribute("mensaje", "Configuración actualizada exitosamente");
            } else {
                System.out.println(" Error al actualizar configuración");
                request.setAttribute("error", "Error al actualizar la configuración");
            }
            
        } catch (NumberFormatException e) {
            System.err.println(" Error de formato: " + e.getMessage());
            request.setAttribute("error", "Formato de número inválido");
        } catch (IllegalArgumentException e) {
            System.err.println(" Error de validación: " + e.getMessage());
            request.setAttribute("error", e.getMessage());
        } catch (Exception e) {
            System.err.println(" Error inesperado: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Error al procesar la solicitud");
        }
        
        // Volver a mostrar la página
        doGet(request, response);
    }
}