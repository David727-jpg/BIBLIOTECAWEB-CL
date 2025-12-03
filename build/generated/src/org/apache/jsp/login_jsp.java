package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class login_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n");
      out.write("    <title>Login - Sistema Biblioteca UDB</title>\n");
      out.write("    <style>\n");
      out.write("        * {\n");
      out.write("            margin: 0;\n");
      out.write("            padding: 0;\n");
      out.write("            box-sizing: border-box;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        body {\n");
      out.write("            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;\n");
      out.write("            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n");
      out.write("            min-height: 100vh;\n");
      out.write("            display: flex;\n");
      out.write("            justify-content: center;\n");
      out.write("            align-items: center;\n");
      out.write("            padding: 20px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .login-container {\n");
      out.write("            background: white;\n");
      out.write("            border-radius: 20px;\n");
      out.write("            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);\n");
      out.write("            overflow: hidden;\n");
      out.write("            max-width: 400px;\n");
      out.write("            width: 100%;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .login-header {\n");
      out.write("            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n");
      out.write("            color: white;\n");
      out.write("            padding: 40px 30px;\n");
      out.write("            text-align: center;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .login-header h1 {\n");
      out.write("            font-size: 28px;\n");
      out.write("            margin-bottom: 10px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .login-header p {\n");
      out.write("            font-size: 14px;\n");
      out.write("            opacity: 0.9;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .login-form {\n");
      out.write("            padding: 40px 30px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .form-group {\n");
      out.write("            margin-bottom: 25px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .form-group label {\n");
      out.write("            display: block;\n");
      out.write("            margin-bottom: 8px;\n");
      out.write("            color: #333;\n");
      out.write("            font-weight: 500;\n");
      out.write("            font-size: 14px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .form-group input {\n");
      out.write("            width: 100%;\n");
      out.write("            padding: 12px 15px;\n");
      out.write("            border: 2px solid #e1e8ed;\n");
      out.write("            border-radius: 8px;\n");
      out.write("            font-size: 14px;\n");
      out.write("            transition: all 0.3s;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .form-group input:focus {\n");
      out.write("            outline: none;\n");
      out.write("            border-color: #667eea;\n");
      out.write("            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .btn-login {\n");
      out.write("            width: 100%;\n");
      out.write("            padding: 14px;\n");
      out.write("            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n");
      out.write("            color: white;\n");
      out.write("            border: none;\n");
      out.write("            border-radius: 8px;\n");
      out.write("            font-size: 16px;\n");
      out.write("            font-weight: 600;\n");
      out.write("            cursor: pointer;\n");
      out.write("            transition: transform 0.2s;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .btn-login:hover {\n");
      out.write("            transform: translateY(-2px);\n");
      out.write("            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .btn-login:active {\n");
      out.write("            transform: translateY(0);\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .alert {\n");
      out.write("            padding: 12px 15px;\n");
      out.write("            border-radius: 8px;\n");
      out.write("            margin-bottom: 20px;\n");
      out.write("            font-size: 14px;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .alert-error {\n");
      out.write("            background-color: #fee;\n");
      out.write("            border: 1px solid #fcc;\n");
      out.write("            color: #c33;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .alert-success {\n");
      out.write("            background-color: #efe;\n");
      out.write("            border: 1px solid #cfc;\n");
      out.write("            color: #3c3;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .login-footer {\n");
      out.write("            text-align: center;\n");
      out.write("            padding: 20px;\n");
      out.write("            background: #f8f9fa;\n");
      out.write("            font-size: 13px;\n");
      out.write("            color: #666;\n");
      out.write("        }\n");
      out.write("        \n");
      out.write("        .icon {\n");
      out.write("            font-size: 50px;\n");
      out.write("            margin-bottom: 10px;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("    <div class=\"login-container\">\n");
      out.write("        <div class=\"login-header\">\n");
      out.write("            <div class=\"icon\"></div>\n");
      out.write("            <h1>Sistema de Biblioteca</h1>\n");
      out.write("            <p>Universidad Don Bosco</p>\n");
      out.write("        </div>\n");
      out.write("        \n");
      out.write("        <div class=\"login-form\">\n");
      out.write("            ");
 
                String error = (String) request.getAttribute("error");
                String mensaje = request.getParameter("mensaje");
                
                if (error != null && !error.isEmpty()) { 
            
      out.write("\n");
      out.write("                <div class=\"alert alert-error\">\n");
      out.write("                     ");
      out.print( error );
      out.write("\n");
      out.write("                </div>\n");
      out.write("            ");
 } 
      out.write("\n");
      out.write("            \n");
      out.write("            ");
 if (mensaje != null && !mensaje.isEmpty()) { 
      out.write("\n");
      out.write("                <div class=\"alert alert-success\">\n");
      out.write("                     ");
      out.print( mensaje );
      out.write("\n");
      out.write("                </div>\n");
      out.write("            ");
 } 
      out.write("\n");
      out.write("            \n");
      out.write("            <form method=\"post\" action=\"login\">\n");
      out.write("                <div class=\"form-group\">\n");
      out.write("                    <label for=\"email\">Correo Electrónico</label>\n");
      out.write("                    <input \n");
      out.write("                        type=\"email\" \n");
      out.write("                        id=\"email\" \n");
      out.write("                        name=\"email\" \n");
      out.write("                        placeholder=\"ejemplo@udb.edu\" \n");
      out.write("                        required\n");
      out.write("                        autofocus>\n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("                <div class=\"form-group\">\n");
      out.write("                    <label for=\"password\">Contraseña</label>\n");
      out.write("                    <input \n");
      out.write("                        type=\"password\" \n");
      out.write("                        id=\"password\" \n");
      out.write("                        name=\"password\" \n");
      out.write("                        placeholder=\"••••••••\" \n");
      out.write("                        required>\n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("                <button type=\"submit\" class=\"btn-login\">\n");
      out.write("                    Iniciar Sesión\n");
      out.write("                </button>\n");
      out.write("            </form>\n");
      out.write("        </div>\n");
      out.write("        \n");
      out.write("        <div class=\"login-footer\">\n");
      out.write("            <p>Usuarios de prueba:</p>\n");
      out.write("            <p><strong>Admin:</strong> admin@udb.edu / 1234</p>\n");
      out.write("            <p><strong>Profesor:</strong> profesor@udb.edu / 1234</p>\n");
      out.write("            <p><strong>Alumno:</strong> alumno@udb.edu / 1234</p>\n");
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
