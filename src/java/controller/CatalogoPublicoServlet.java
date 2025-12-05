package controller;

import Model.Ejemplar;
import service.EjemplarService;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/catalogo-publico")
public class CatalogoPublicoServlet extends HttpServlet {
    
    private EjemplarService ejemplarService;
    
    @Override
    public void init() throws ServletException {
        ejemplarService = new EjemplarService();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String termino = request.getParameter("buscar");
        
        if (termino != null && !termino.trim().isEmpty()) {
            // Buscar ejemplares
            List<Ejemplar> resultados = buscarEjemplares(termino);
            request.setAttribute("ejemplares", resultados);
        }
        
        // Redirigir a index.jsp con los resultados
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
    
    private List<Ejemplar> buscarEjemplares(String termino) {
        // Buscar por título
        List<Ejemplar> resultadosTitulo = ejemplarService.buscarEjemplarPorTitulo(termino);
        
        // Buscar por autor
        List<Ejemplar> resultadosAutor = ejemplarService.buscarEjemplarPorAutor(termino);
        
        // Combinar resultados sin duplicados
        resultadosTitulo.addAll(resultadosAutor);
        
        return resultadosTitulo.stream()
                .distinct()
                .collect(Collectors.toList());
    }
}