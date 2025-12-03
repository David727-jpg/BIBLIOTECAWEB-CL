<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="Model.Usuario" %>
<%@ page import="Model.Prestamo" %>
<%@ page import="Model.Ejemplar" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<%@ page import="java.util.concurrent.TimeUnit" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login");
        return;
    }
    
    List<Prestamo> prestamos = (List<Prestamo>) request.getAttribute("prestamos");
    List<Ejemplar> ejemplaresDisponibles = (List<Ejemplar>) request.getAttribute("ejemplaresDisponibles");
    List<Usuario> usuarios = (List<Usuario>) request.getAttribute("usuarios");
    Boolean mostrarFormulario = (Boolean) request.getAttribute("mostrarFormulario");
    Prestamo prestamoDevolver = (Prestamo) request.getAttribute("prestamoDevolver");
    Double moraCalculada = (Double) request.getAttribute("moraCalculada");
    String mensaje = (String) request.getAttribute("mensaje");
    String error = (String) request.getAttribute("error");
    
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestión de Préstamos - Biblioteca UDB</title>
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <nav class="navbar">
        <h1>Gestión de Préstamos</h1>
        <div class="navbar-menu">
            <a href="dashboard">Inicio</a>
            <% if ("ADMIN".equals(usuario.getTipo())) { %>
                <a href="usuarios">Usuarios</a>
                <a href="ejemplares">Ejemplares</a>
            <% } %>
            <a href="logout">Salir</a>
        </div>
    </nav>
    
    <div class="container">
        <!-- Mensajes -->
        <% if (mensaje != null) { %>
            <div class="alert alert-success"><%= mensaje %></div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="alert alert-error"><%= error %></div>
        <% } %>
        
        <% if (usuario.getMora() > 0) { %>
            <div class="alert alert-warning">
                <strong>Atención:</strong> Tiene mora pendiente de $<%= String.format("%.2f", usuario.getMora()) %>. 
                Debe pagar antes de realizar nuevos préstamos.
            </div>
        <% } %>
        
        <!-- Estadísticas rápidas -->
        <div class="grid" style="margin-bottom: 2rem;">
            <div class="stat-card">
                <h3><%= prestamos != null ? prestamos.stream().filter(p -> "ACTIVO".equals(p.getEstado())).count() : 0 %></h3>
                <p>Préstamos Activos</p>
            </div>
            <div class="stat-card">
                <h3><%= prestamos != null ? prestamos.stream().filter(p -> "DEVUELTO".equals(p.getEstado())).count() : 0 %></h3>
                <p>Devueltos</p>
            </div>
            <div class="stat-card">
                <h3><%= prestamos != null ? prestamos.size() : 0 %></h3>
                <p>Total Préstamos</p>
            </div>
        </div>
        
        <!-- Lista de préstamos -->
        <div class="card">
            <div class="flex justify-between items-center mb-2">
                <h2>Lista de Préstamos</h2>
                <% if ("ADMIN".equals(usuario.getTipo()) || "PROFESOR".equals(usuario.getTipo())) { %>
                    <a href="prestamos?action=nuevo" class="btn">
                        Nuevo Préstamo
                    </a>
                <% } %>
            </div>
            
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <% if ("ADMIN".equals(usuario.getTipo())) { %>
                            <th>Usuario ID</th>
                        <% } %>
                        <th>Ejemplar ID</th>
                        <th>Fecha Préstamo</th>
                        <th>Fecha Devolución</th>
                        <th>Estado</th>
                        <th>Mora</th>
                        <th>Días</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (prestamos != null && !prestamos.isEmpty()) {
                        for (Prestamo p : prestamos) { 
                            // Calcular días
                            String textoDias = "";
                            String claseDias = "";
                            
                            if ("ACTIVO".equals(p.getEstado())) {
                                long diff = new Date().getTime() - p.getFechadePrestamo().getTime();
                                long diasTranscurridos = TimeUnit.DAYS.convert(diff, TimeUnit.MILLISECONDS);
                                long diasRestantes = 15 - diasTranscurridos;
                                
                                if (diasRestantes > 5) {
                                    textoDias = diasRestantes + " días";
                                    claseDias = "badge-devuelto";
                                } else if (diasRestantes > 0) {
                                    textoDias = diasRestantes + " días";
                                    claseDias = "badge-activo";
                                } else {
                                    textoDias = Math.abs(diasRestantes) + " días vencido";
                                    claseDias = "badge-admin";
                                }
                            } else {
                                textoDias = "Devuelto";
                                claseDias = "badge-devuelto";
                            }
                    %>
                        <tr>
                            <td><%= p.getId() %></td>
                            <% if ("ADMIN".equals(usuario.getTipo())) { %>
                                <td><%= p.getIdUsuario() %></td>
                            <% } %>
                            <td><%= p.getIdEjemplar() %></td>
                            <td><%= sdf.format(p.getFechadePrestamo()) %></td>
                            <td>
                                <%= p.getFechaDeDevolucion() != null ? sdf.format(p.getFechaDeDevolucion()) : "Pendiente" %>
                            </td>
                            <td>
                                <span class="badge <%= "ACTIVO".equals(p.getEstado()) ? "badge-activo" : "badge-devuelto" %>">
                                    <%= p.getEstado() %>
                                </span>
                            </td>
                            <td>
                                <% if (p.getMora() > 0) { %>
                                    <strong style="color: #dc3545;">
                                        $<%= String.format("%.2f", p.getMora()) %>
                                    </strong>
                                <% } else { %>
                                    $0.00
                                <% } %>
                            </td>
                            <td>
                                <span class="badge <%= claseDias %>">
                                    <%= textoDias %>
                                </span>
                            </td>
                            <td>
                                <% if ("ACTIVO".equals(p.getEstado())) { %>
                                    <a href="prestamos?action=devolver&id=<%= p.getId() %>" 
                                       class="btn btn-success" style="padding: 0.3rem 0.8rem; font-size: 0.85rem;">
                                        Devolver
                                    </a>
                                <% } %>
                            </td>
                        </tr>
                    <% }
                    } else { %>
                        <tr>
                            <td colspan="<%= "ADMIN".equals(usuario.getTipo()) ? "9" : "8" %>" style="text-align: center;">
                                No hay préstamos registrados
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        
        <!-- Formulario nuevo préstamo -->
        <% if (mostrarFormulario != null && mostrarFormulario) { %>
        <div class="card">
            <h3>Registrar Nuevo Préstamo</h3>
            
            <form method="post" action="prestamos">
                <input type="hidden" name="action" value="crear">
                
                <% if ("ADMIN".equals(usuario.getTipo()) && usuarios != null) { %>
                    <div class="form-group">
                        <label>Usuario</label>
                        <select name="usuarioId" required>
                            <option value="">Seleccione usuario...</option>
                            <% for (Usuario u : usuarios) { %>
                                <option value="<%= u.getId() %>">
                                    <%= u.getNombre() %> - <%= u.getEmail() %>
                                </option>
                            <% } %>
                        </select>
                    </div>
                <% } %>
                
                <div class="form-group">
                    <label>Ejemplar</label>
                    <select name="ejemplarId" required>
                        <option value="">Seleccione ejemplar...</option>
                        <% if (ejemplaresDisponibles != null) {
                            for (Ejemplar e : ejemplaresDisponibles) { %>
                                <option value="<%= e.getId() %>">
                                    <%= e.getTitulo() %> - <%= e.getTipo() %> 
                                    (Disponibles: <%= e.getCantidadDisponible() %>)
                                </option>
                        <%  }
                        } %>
                    </select>
                </div>
                
                <div style="background: #f8f9fa; padding: 1rem; border-radius: 4px; margin: 1rem 0;">
                    <strong>Información del Préstamo:</strong>
                    <ul style="margin-left: 1.5rem; margin-top: 0.5rem;">
                        <li>Duración: 15 días</li>
                        <li>Mora diaria: $2.50 por día de retraso</li>
                        <li>Límite de préstamos: 3 simultáneos</li>
                    </ul>
                </div>
                
                <div class="flex gap-1">
                    <button type="submit" class="btn">Registrar Préstamo</button>
                    <a href="prestamos" class="btn btn-secondary">Cancelar</a>
                </div>
            </form>
        </div>
        <% } %>
        
        <!-- Formulario devolución -->
        <% if (prestamoDevolver != null) { %>
        <div class="card">
            <h3>Registrar Devolución</h3>
            
            <div style="background: #f8f9fa; padding: 1rem; border-radius: 4px; margin-bottom: 1rem;">
                <p><strong>ID Préstamo:</strong> <%= prestamoDevolver.getId() %></p>
                <p><strong>ID Ejemplar:</strong> <%= prestamoDevolver.getIdEjemplar() %></p>
                <p><strong>Fecha Préstamo:</strong> <%= sdf.format(prestamoDevolver.getFechadePrestamo()) %></p>
                <p><strong>Fecha Actual:</strong> <%= sdf.format(new Date()) %></p>
            </div>
            
            <% if (moraCalculada != null && moraCalculada > 0) { %>
                <div class="alert alert-warning">
                    <strong>Mora Generada:</strong> 
                    <span style="font-size: 1.5rem; font-weight: bold;">
                        $<%= String.format("%.2f", moraCalculada) %>
                    </span>
                    <br>
                    <small>Esta mora será agregada al registro del usuario.</small>
                </div>
            <% } else { %>
                <div class="alert alert-success">
                    Devolución a tiempo - Sin mora generada
                </div>
            <% } %>
            
            <form method="post" action="prestamos">
                <input type="hidden" name="action" value="devolver">
                <input type="hidden" name="prestamoId" value="<%= prestamoDevolver.getId() %>">
                
                <div class="flex gap-1">
                    <button type="submit" class="btn">Confirmar Devolución</button>
                    <a href="prestamos" class="btn btn-secondary">Cancelar</a>
                </div>
            </form>
        </div>
        <% } %>
    </div>
</body>
</html>