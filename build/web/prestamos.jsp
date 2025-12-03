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
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Préstamos - Sistema Biblioteca UDB</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f7fa;
        }
        
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .navbar h1 { font-size: 24px; }
        
        .navbar-right {
            display: flex;
            gap: 15px;
        }
        
        .btn-navbar {
            background: rgba(255,255,255,0.2);
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s;
            font-size: 14px;
        }
        
        .btn-navbar:hover { background: rgba(255,255,255,0.3); }
        
        .container {
            max-width: 1400px;
            margin: 30px auto;
            padding: 0 20px;
        }
        
        .alert {
            padding: 15px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .alert-success {
            background: #d4edda;
            border: 1px solid #c3e6cb;
            color: #155724;
        }
        
        .alert-error {
            background: #f8d7da;
            border: 1px solid #f5c6cb;
            color: #721c24;
        }
        
        .alert-warning {
            background: #fff3cd;
            border: 1px solid #ffeaa7;
            color: #856404;
        }
        
        .stats-bar {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            text-align: center;
        }
        
        .stat-card h4 {
            font-size: 32px;
            margin-bottom: 5px;
        }
        
        .stat-card.activos h4 { color: #667eea; }
        .stat-card.devueltos h4 { color: #38ef7d; }
        .stat-card.mora h4 { color: #f5576c; }
        
        .stat-card p {
            color: #666;
            font-size: 14px;
        }
        
        .card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-bottom: 30px;
        }
        
        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        
        .header-section h3 { color: #333; }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }
        
        .table-container {
            overflow-x: auto;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        thead {
            background: #f8f9fa;
        }
        
        th {
            padding: 15px;
            text-align: left;
            color: #555;
            font-weight: 600;
            font-size: 14px;
            border-bottom: 2px solid #dee2e6;
        }
        
        td {
            padding: 15px;
            border-bottom: 1px solid #dee2e6;
            font-size: 14px;
            color: #333;
        }
        
        tbody tr:hover {
            background: #f8f9fa;
        }
        
        .badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .badge-activo {
            background: #fff3cd;
            color: #856404;
        }
        
        .badge-devuelto {
            background: #d4edda;
            color: #155724;
        }
        
        .btn-action {
            padding: 6px 12px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 12px;
            margin-right: 5px;
            transition: all 0.3s;
        }
        
        .btn-devolver {
            background: #28a745;
            color: white;
        }
        
        .btn-devolver:hover {
            background: #218838;
        }
        
        .btn-detalles {
            background: #17a2b8;
            color: white;
        }
        
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.5);
            z-index: 1000;
            align-items: center;
            justify-content: center;
        }
        
        .modal.active { display: flex; }
        
        .modal-content {
            background: white;
            border-radius: 12px;
            padding: 30px;
            max-width: 600px;
            width: 90%;
            max-height: 90vh;
            overflow-y: auto;
        }
        
        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        
        .btn-close {
            background: none;
            border: none;
            font-size: 24px;
            cursor: pointer;
            color: #999;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            color: #555;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 8px;
        }
        
        .form-group input,
        .form-group select {
            width: 100%;
            padding: 12px;
            border: 2px solid #e1e8ed;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s;
        }
        
        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        
        .form-actions {
            display: flex;
            gap: 10px;
            justify-content: flex-end;
            margin-top: 20px;
        }
        
        .btn-secondary {
            background: #6c757d;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }
        
        .info-box {
            background: #f8f9fa;
            border-left: 4px solid #667eea;
            padding: 15px;
            border-radius: 8px;
            margin: 15px 0;
        }
        
        .info-box h4 {
            color: #333;
            margin-bottom: 10px;
        }
        
        .info-box p {
            color: #666;
            font-size: 14px;
            margin: 5px 0;
        }
        
        .mora-warning {
            background: #fff3cd;
            border-left: 4px solid #ffc107;
            padding: 15px;
            border-radius: 8px;
            margin: 15px 0;
        }
        
        .mora-warning h4 {
            color: #856404;
            margin-bottom: 5px;
        }
        
        .mora-amount {
            font-size: 24px;
            font-weight: bold;
            color: #dc3545;
        }
        
        .timeline-item {
            display: flex;
            gap: 15px;
            padding: 15px 0;
            border-bottom: 1px solid #e1e8ed;
        }
        
        .timeline-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            flex-shrink: 0;
        }
        
        .timeline-icon.prestamo {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        
        .timeline-icon.devolucion {
            background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
        }
        
        .timeline-content {
            flex: 1;
        }
        
        .timeline-content h5 {
            color: #333;
            margin-bottom: 5px;
        }
        
        .timeline-content p {
            color: #666;
            font-size: 13px;
        }
        
        .dias-restantes {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            margin-left: 10px;
        }
        
        .dias-ok {
            background: #d4edda;
            color: #155724;
        }
        
        .dias-advertencia {
            background: #fff3cd;
            color: #856404;
        }
        
        .dias-vencido {
            background: #f8d7da;
            color: #721c24;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <h1> Gestión de Préstamos</h1>
        <div class="navbar-right">
            <a href="dashboard" class="btn-navbar">Dashboard</a>
            <a href="logout" class="btn-navbar">Cerrar Sesión</a>
        </div>
    </nav>
    
    <div class="container">
        <% if (mensaje != null) { %>
            <div class="alert alert-success"> <%= mensaje %></div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="alert alert-error"> <%= error %></div>
        <% } %>
        
        <% if (usuario.getMora() > 0) { %>
            <div class="alert alert-warning">
                ⚠️ <strong>Atención:</strong> Tiene mora pendiente de $<%= String.format("%.2f", usuario.getMora()) %>. 
                Debe pagar antes de realizar nuevos préstamos.
            </div>
        <% } %>
        
        <!-- Estadísticas -->
        <div class="stats-bar">
            <div class="stat-card activos">
                <h4><%= prestamos != null ? prestamos.stream().filter(p -> "ACTIVO".equals(p.getEstado())).count() : 0 %></h4>
                <p> Préstamos Activos</p>
            </div>
            <div class="stat-card devueltos">
                <h4><%= prestamos != null ? prestamos.stream().filter(p -> "DEVUELTO".equals(p.getEstado())).count() : 0 %></h4>
                <p> Devueltos</p>
            </div>
            <div class="stat-card mora">
                <h4><%= prestamos != null ? prestamos.stream().filter(p -> p.getMora() > 0).count() : 0 %></h4>
                <p> Con Mora</p>
            </div>
            <div class="stat-card">
                <h4><%= prestamos != null ? prestamos.size() : 0 %></h4>
                <p> Total Préstamos</p>
            </div>
        </div>
        
        <!-- Tabla de préstamos -->
        <div class="card">
            <div class="header-section">
                <h3> Lista de Préstamos</h3>
                <div>
                    <% if ("ADMIN".equals(usuario.getTipo()) || "PROFESOR".equals(usuario.getTipo())) { %>
                        <a href="prestamos?action=nuevo" class="btn-primary">
                             Nuevo Préstamo
                        </a>
                    <% } %>
                </div>
            </div>
            
            <div class="table-container">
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
                                // Calcular días transcurridos
                                long diasTranscurridos = 0;
                                String claseDias = "dias-ok";
                                String textoDias = "";
                                
                                if ("ACTIVO".equals(p.getEstado())) {
                                    long diff = new Date().getTime() - p.getFechadePrestamo().getTime();
                                    diasTranscurridos = TimeUnit.DAYS.convert(diff, TimeUnit.MILLISECONDS);
                                    
                                    long diasRestantes = 15 - diasTranscurridos;
                                    
                                    if (diasRestantes > 5) {
                                        claseDias = "dias-ok";
                                        textoDias = diasRestantes + " días restantes";
                                    } else if (diasRestantes > 0) {
                                        claseDias = "dias-advertencia";
                                        textoDias = diasRestantes + " días restantes";
                                    } else {
                                        claseDias = "dias-vencido";
                                        textoDias = Math.abs(diasRestantes) + " días vencido";
                                    }
                                } else {
                                    textoDias = "Devuelto";
                                    claseDias = "dias-ok";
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
                                    <span class="badge badge-<%= p.getEstado().toLowerCase() %>">
                                        <%= "ACTIVO".equals(p.getEstado()) ? " Activo" : " Devuelto" %>
                                    </span>
                                </td>
                                <td>
                                    <% if (p.getMora() > 0) { %>
                                        <span style="color: #dc3545; font-weight: 600;">
                                            $<%= String.format("%.2f", p.getMora()) %>
                                        </span>
                                    <% } else { %>
                                        <span style="color: #28a745;">$0.00</span>
                                    <% } %>
                                </td>
                                <td>
                                    <span class="dias-restantes <%= claseDias %>">
                                        <%= textoDias %>
                                    </span>
                                </td>
                                <td>
                                    <% if ("ACTIVO".equals(p.getEstado())) { %>
                                        <a href="prestamos?action=devolver&id=<%= p.getId() %>" 
                                           class="btn-action btn-devolver">
                                            ✅ Devolver
                                        </a>
                                    <% } %>
                                </td>
                            </tr>
                        <% }
                        } else { %>
                            <tr>
                                <td colspan="<%= "ADMIN".equals(usuario.getTipo()) ? "9" : "8" %>" 
                                    style="text-align: center; padding: 30px;">
                                    No hay préstamos registrados
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    
    <!-- Modal Nuevo Préstamo -->
    <% if (mostrarFormulario != null && mostrarFormulario) { %>
    <div id="modalNuevoPrestamo" class="modal active">
        <div class="modal-content">
            <div class="modal-header">
                <h3> Registrar Nuevo Préstamo</h3>
                <a href="prestamos" class="btn-close">&times;</a>
            </div>
            
            <form method="post" action="prestamos">
                <input type="hidden" name="action" value="crear">
                
                <% if ("ADMIN".equals(usuario.getTipo()) && usuarios != null) { %>
                    <div class="form-group">
                        <label> Usuario</label>
                        <select name="usuarioId" required>
                            <option value="">Seleccione usuario...</option>
                            <% for (Usuario u : usuarios) { %>
                                <option value="<%= u.getId() %>">
                                    <%= u.getNombre() %> (<%= u.getEmail() %>) - <%= u.getTipo() %>
                                </option>
                            <% } %>
                        </select>
                    </div>
                <% } %>
                
                <div class="form-group">
                    <label> Ejemplar</label>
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
                
                <div class="info-box">
                    <h4> Información del Préstamo</h4>
                    <p>• Duración: 15 días</p>
                    <p>• Mora diaria: $2.50 por día de retraso</p>
                    <p>• Límite de préstamos: 3 ejemplares simultáneos</p>
                </div>
                
                <div class="form-actions">
                    <a href="prestamos" class="btn-secondary">Cancelar</a>
                    <button type="submit" class="btn-primary">✅ Registrar Préstamo</button>
                </div>
            </form>
        </div>
    </div>
    <% } %>
    
    <!-- Modal Devolución -->
    <% if (prestamoDevolver != null) { %>
    <div id="modalDevolucion" class="modal active">
        <div class="modal-content">
            <div class="modal-header">
                <h3> Registrar Devolución</h3>
                <a href="prestamos" class="btn-close">&times;</a>
            </div>
            
            <div class="info-box">
                <h4> Información del Préstamo</h4>
                <p><strong>ID Préstamo:</strong> <%= prestamoDevolver.getId() %></p>
                <p><strong>ID Ejemplar:</strong> <%= prestamoDevolver.getIdEjemplar() %></p>
                <p><strong>Fecha Préstamo:</strong> <%= sdf.format(prestamoDevolver.getFechadePrestamo()) %></p>
                <p><strong>Fecha Actual:</strong> <%= sdf.format(new Date()) %></p>
            </div>
            
            <% if (moraCalculada != null && moraCalculada > 0) { %>
                <div class="mora-warning">
                    <h4> Mora Generada</h4>
                    <p class="mora-amount">$<%= String.format("%.2f", moraCalculada) %></p>
                    <p style="margin-top: 10px; font-size: 13px;">
                        Esta mora será agregada al registro del usuario.
                    </p>
                </div>
            <% } else { %>
                <div class="alert alert-success" style="margin: 15px 0;">
                     Devolución a tiempo - Sin mora generada
                </div>
            <% } %>
            
            <form method="post" action="prestamos">
                <input type="hidden" name="action" value="devolver">
                <input type="hidden" name="prestamoId" value="<%= prestamoDevolver.getId() %>">
                
                <div class="form-actions">
                    <a href="prestamos" class="btn-secondary">Cancelar</a>
                    <button type="submit" class="btn-primary">
                         Confirmar Devolución
                    </button>
                </div>
            </form>
        </div>
    </div>
    <% } %>
    
    <script>
        // Cerrar modal al hacer clic fuera
        window.onclick = function(event) {
            if (event.target.classList.contains('modal')) {
                window.location.href = 'prestamos';
            }
        }
    </script>
</body>
</html>