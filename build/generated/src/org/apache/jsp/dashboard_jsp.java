package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import Model.Usuario;
import Model.Prestamo;
import java.util.List;

public final class dashboard_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");

    // Verificar sesión
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login");
        return;
    }
    String tipoUsuario = usuario.getTipo();

      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n");
      out.write("    <title>Dashboard - Sistema Biblioteca UDB</title>\n");
      out.write("    <style>\n");
      out.write("        * {\n");
      out.write("            margin: 0;\n");
      out.write("            padding: 0;\n");
      out.write("            box-sizing: border-box;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        body {\n");
      out.write("            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;\n");
      out.write("            background: #f5f7fa;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .navbar {\n");
      out.write("            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n");
      out.write("            color: white;\n");
      out.write("            padding: 15px 30px;\n");
      out.write("            display: flex;\n");
      out.write("            justify-content: space-between;\n");
      out.write("            align-items: center;\n");
      out.write("            box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .navbar h1 {\n");
      out.write("            font-size: 24px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .navbar-right {\n");
      out.write("            display: flex;\n");
      out.write("            align-items: center;\n");
      out.write("            gap: 20px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .user-info {\n");
      out.write("            display: flex;\n");
      out.write("            align-items: center;\n");
      out.write("            gap: 10px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .btn-logout {\n");
      out.write("            background: rgba(255,255,255,0.2);\n");
      out.write("            color: white;\n");
      out.write("            padding: 8px 16px;\n");
      out.write("            border: none;\n");
      out.write("            border-radius: 6px;\n");
      out.write("            cursor: pointer;\n");
      out.write("            text-decoration: none;\n");
      out.write("            transition: all 0.3s;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .btn-logout:hover {\n");
      out.write("            background: rgba(255,255,255,0.3);\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .container {\n");
      out.write("            max-width: 1200px;\n");
      out.write("            margin: 30px auto;\n");
      out.write("            padding: 0 20px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .welcome-section {\n");
      out.write("            background: white;\n");
      out.write("            padding: 30px;\n");
      out.write("            border-radius: 12px;\n");
      out.write("            margin-bottom: 30px;\n");
      out.write("            box-shadow: 0 2px 10px rgba(0,0,0,0.05);\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .welcome-section h2 {\n");
      out.write("            color: #333;\n");
      out.write("            margin-bottom: 10px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .welcome-section p {\n");
      out.write("            color: #666;\n");
      out.write("            font-size: 14px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .stats-grid {\n");
      out.write("            display: grid;\n");
      out.write("            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));\n");
      out.write("            gap: 20px;\n");
      out.write("            margin-bottom: 30px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .stat-card {\n");
      out.write("            background: white;\n");
      out.write("            padding: 25px;\n");
      out.write("            border-radius: 12px;\n");
      out.write("            box-shadow: 0 2px 10px rgba(0,0,0,0.05);\n");
      out.write("            display: flex;\n");
      out.write("            align-items: center;\n");
      out.write("            gap: 20px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .stat-icon {\n");
      out.write("            font-size: 40px;\n");
      out.write("            width: 70px;\n");
      out.write("            height: 70px;\n");
      out.write("            display: flex;\n");
      out.write("            align-items: center;\n");
      out.write("            justify-content: center;\n");
      out.write("            border-radius: 12px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .stat-icon.blue { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }\n");
      out.write("        .stat-icon.green { background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%); }\n");
      out.write("        .stat-icon.orange { background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); }\n");
      out.write("        .stat-icon.purple { background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%); }\n");
      out.write("        \n");
      out.write("        .stat-content h3 {\n");
      out.write("            font-size: 32px;\n");
      out.write("            color: #333;\n");
      out.write("            margin-bottom: 5px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .stat-content p {\n");
      out.write("            color: #666;\n");
      out.write("            font-size: 14px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .menu-grid {\n");
      out.write("            display: grid;\n");
      out.write("            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));\n");
      out.write("            gap: 20px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .menu-card {\n");
      out.write("            background: white;\n");
      out.write("            padding: 30px;\n");
      out.write("            border-radius: 12px;\n");
      out.write("            box-shadow: 0 2px 10px rgba(0,0,0,0.05);\n");
      out.write("            text-align: center;\n");
      out.write("            transition: transform 0.3s, box-shadow 0.3s;\n");
      out.write("            cursor: pointer;\n");
      out.write("            text-decoration: none;\n");
      out.write("            color: inherit;\n");
      out.write("            display: block;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .menu-card:hover {\n");
      out.write("            transform: translateY(-5px);\n");
      out.write("            box-shadow: 0 10px 30px rgba(0,0,0,0.1);\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .menu-card .icon {\n");
      out.write("            font-size: 50px;\n");
      out.write("            margin-bottom: 15px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .menu-card h3 {\n");
      out.write("            color: #333;\n");
      out.write("            margin-bottom: 10px;\n");
      out.write("            font-size: 20px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .menu-card p {\n");
      out.write("            color: #666;\n");
      out.write("            font-size: 14px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .badge {\n");
      out.write("            display: inline-block;\n");
      out.write("            padding: 4px 12px;\n");
      out.write("            border-radius: 20px;\n");
      out.write("            font-size: 12px;\n");
      out.write("            font-weight: 600;\n");
      out.write("            margin-left: 10px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .badge-admin { background: #667eea; color: white; }\n");
      out.write("        .badge-profesor { background: #38ef7d; color: white; }\n");
      out.write("        .badge-alumno { background: #4facfe; color: white; }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("    <nav class=\"navbar\">\n");
      out.write("        <h1>Sistema de Biblioteca UDB</h1>\n");
      out.write("        <div class=\"navbar-right\">\n");
      out.write("            <div class=\"user-info\">\n");
      out.write("                <span> ");
      out.print( usuario.getNombre() );
      out.write("</span>\n");
      out.write("                <span class=\"badge badge-");
      out.print( tipoUsuario.toLowerCase() );
      out.write("\">\n");
      out.write("                    ");
      out.print( tipoUsuario );
      out.write("\n");
      out.write("                </span>\n");
      out.write("            </div>\n");
      out.write("            <a href=\"logout\" class=\"btn-logout\">Cerrar Sesión</a>\n");
      out.write("        </div>\n");
      out.write("    </nav>\n");
      out.write("    \n");
      out.write("    <div class=\"container\">\n");
      out.write("        <div class=\"welcome-section\">\n");
      out.write("            <h2>Bienvenido, ");
      out.print( usuario.getNombre() );
      out.write("! </h2>\n");
      out.write("            <p>Panel de control del sistema de biblioteca</p>\n");
      out.write("        </div>\n");
      out.write("        \n");
      out.write("        ");
      out.write("\n");
      out.write("        ");
 if ("ADMIN".equals(tipoUsuario)) { 
            Integer totalPrestamosActivos = (Integer) request.getAttribute("totalPrestamosActivos");
            Integer totalEjemplaresDisponibles = (Integer) request.getAttribute("totalEjemplaresDisponibles");
            Integer totalUsuarios = (Integer) request.getAttribute("totalUsuarios");
        
      out.write("\n");
      out.write("            <div class=\"stats-grid\">\n");
      out.write("                <div class=\"stat-card\">\n");
      out.write("                    <div class=\"stat-icon blue\"></div>\n");
      out.write("                    <div class=\"stat-content\">\n");
      out.write("                        <h3>");
      out.print( totalPrestamosActivos != null ? totalPrestamosActivos : 0 );
      out.write("</h3>\n");
      out.write("                        <p>Préstamos Activos</p>\n");
      out.write("                    </div>\n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("                <div class=\"stat-card\">\n");
      out.write("                    <div class=\"stat-icon green\"></div>\n");
      out.write("                    <div class=\"stat-content\">\n");
      out.write("                        <h3>");
      out.print( totalEjemplaresDisponibles != null ? totalEjemplaresDisponibles : 0 );
      out.write("</h3>\n");
      out.write("                        <p>Ejemplares Disponibles</p>\n");
      out.write("                    </div>\n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("                <div class=\"stat-card\">\n");
      out.write("                    <div class=\"stat-icon purple\"></div>\n");
      out.write("                    <div class=\"stat-content\">\n");
      out.write("                        <h3>");
      out.print( totalUsuarios != null ? totalUsuarios : 0 );
      out.write("</h3>\n");
      out.write("                        <p>Usuarios Registrados</p>\n");
      out.write("                    </div>\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("        ");
 } else { 
            // Estadísticas para PROFESOR/ALUMNO
            Long misPrestamosActivos = (Long) request.getAttribute("misPrestamosActivos");
            Integer totalEjemplaresDisponibles = (Integer) request.getAttribute("totalEjemplaresDisponibles");
            Double moraPendiente = usuario.getMora();
        
      out.write("\n");
      out.write("            <div class=\"stats-grid\">\n");
      out.write("                <div class=\"stat-card\">\n");
      out.write("                    <div class=\"stat-icon blue\"></div>\n");
      out.write("                    <div class=\"stat-content\">\n");
      out.write("                        <h3>");
      out.print( misPrestamosActivos != null ? misPrestamosActivos : 0 );
      out.write("</h3>\n");
      out.write("                        <p>Mis Préstamos Activos</p>\n");
      out.write("                    </div>\n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("                <div class=\"stat-card\">\n");
      out.write("                    <div class=\"stat-icon green\"></div>\n");
      out.write("                    <div class=\"stat-content\">\n");
      out.write("                        <h3>");
      out.print( totalEjemplaresDisponibles != null ? totalEjemplaresDisponibles : 0 );
      out.write("</h3>\n");
      out.write("                        <p>Ejemplares Disponibles</p>\n");
      out.write("                    </div>\n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("                <div class=\"stat-card\">\n");
      out.write("                    <div class=\"stat-icon orange\"></div>\n");
      out.write("                    <div class=\"stat-content\">\n");
      out.write("                        <h3>$");
      out.print( String.format("%.2f", moraPendiente) );
      out.write("</h3>\n");
      out.write("                        <p>Mora Pendiente</p>\n");
      out.write("                    </div>\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("        ");
 } 
      out.write("\n");
      out.write("        \n");
      out.write("        ");
      out.write("\n");
      out.write("        <div class=\"menu-grid\">\n");
      out.write("            ");
 if ("ADMIN".equals(tipoUsuario)) { 
      out.write("\n");
      out.write("                <a href=\"usuarios\" class=\"menu-card\">\n");
      out.write("                    <div class=\"icon\"></div>\n");
      out.write("                    <h3>Gestionar Usuarios</h3>\n");
      out.write("                    <p>Crear, editar y administrar usuarios del sistema</p>\n");
      out.write("                </a>\n");
      out.write("                \n");
      out.write("                <a href=\"ejemplares\" class=\"menu-card\">\n");
      out.write("                    <div class=\"icon\"></div>\n");
      out.write("                    <h3>Gestionar Ejemplares</h3>\n");
      out.write("                    <p>Agregar y administrar libros, revistas, CDs y tesis</p>\n");
      out.write("                </a>\n");
      out.write("                \n");
      out.write("                <a href=\"prestamos\" class=\"menu-card\">\n");
      out.write("                    <div class=\"icon\"></div>\n");
      out.write("                    <h3>Gestionar Préstamos</h3>\n");
      out.write("                    <p>Ver y administrar todos los préstamos del sistema</p>\n");
      out.write("                </a>\n");
      out.write("                \n");
      out.write("                <a href=\"configuracion\" class=\"menu-card\">\n");
      out.write("                    <div class=\"icon\"></div>\n");
      out.write("                    <h3>Configuración</h3>\n");
      out.write("                    <p>Ajustar parámetros del sistema</p>\n");
      out.write("                </a>\n");
      out.write("            ");
 } else { 
      out.write("\n");
      out.write("                <a href=\"ejemplares?action=disponibles\" class=\"menu-card\">\n");
      out.write("                    <div class=\"icon\"></div>\n");
      out.write("                    <h3>Buscar Ejemplares</h3>\n");
      out.write("                    <p>Consultar ejemplares disponibles</p>\n");
      out.write("                </a>\n");
      out.write("                \n");
      out.write("                <a href=\"prestamos?action=mis-prestamos\" class=\"menu-card\">\n");
      out.write("                    <div class=\"icon\"></div>\n");
      out.write("                    <h3>Mis Préstamos</h3>\n");
      out.write("                    <p>Ver historial de préstamos</p>\n");
      out.write("                </a>\n");
      out.write("                \n");
      out.write("                ");
 if ("PROFESOR".equals(tipoUsuario)) { 
      out.write("\n");
      out.write("                <a href=\"prestamos?action=nuevo\" class=\"menu-card\">\n");
      out.write("                    <div class=\"icon\"></div>\n");
      out.write("                    <h3>Nuevo Préstamo</h3>\n");
      out.write("                    <p>Solicitar préstamo de ejemplar</p>\n");
      out.write("                </a>\n");
      out.write("                ");
 } 
      out.write("\n");
      out.write("            ");
 } 
      out.write("\n");
      out.write("        </div>\n");
      out.write("    </div>\n");
      out.write("</body>\n");
      out.write("</html>");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
