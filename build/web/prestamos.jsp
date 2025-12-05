<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="Model.Usuario, Model.Prestamo, Model.Ejemplar" %>
<%@ page import="java.util.List, java.text.SimpleDateFormat, java.util.Date, java.util.concurrent.TimeUnit" %>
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
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="dashboard">Biblioteca UDB</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav">
                    <li class="nav-item"><a class="nav-link" href="dashboard">Inicio</a></li>
                    <% if ("ADMIN".equals(usuario.getTipo())) { %>
                        <li class="nav-item"><a class="nav-link" href="usuarios">Usuarios</a></li>
                        <li class="nav-item"><a class="nav-link" href="ejemplares">Ejemplares</a></li>
                    <% } %>
                    <li class="nav-item"><a class="nav-link active" href="prestamos">Préstamos</a></li>
                    <li class="nav-item"><a class="nav-link" href="logout">Salir</a></li>
                </ul>
            </div>
        </div>
    </nav>
    
    <div class="container mt-4">
        <h2 class="mb-4">Gestión de Préstamos</h2>
        
        <% if (mensaje != null) { %>
            <div class="alert alert-success alert-dismissible fade show">
                <%= mensaje %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="alert alert-danger alert-dismissible fade show">
                <%= error %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>
        
        <% if (usuario.getMora() > 0) { %>
            <div class="alert alert-warning">
                <strong>Atención:</strong> Tiene mora pendiente de $<%= String.format("%.2f", usuario.getMora()) %>
            </div>
        <% } %>
        
        <!-- Estadísticas -->
        <div class="row g-3 mb-4">
            <div class="col-md-4">
                <div class="card text-center">
                    <div class="card-body">
                        <h3 class="text-warning"><%= prestamos != null ? prestamos.stream().filter(p -> "ACTIVO".equals(p.getEstado())).count() : 0 %></h3>
                        <p class="card-text">Préstamos Activos</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card text-center">
                    <div class="card-body">
                        <h3 class="text-success"><%= prestamos != null ? prestamos.stream().filter(p -> "DEVUELTO".equals(p.getEstado())).count() : 0 %></h3>
                        <p class="card-text">Devueltos</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card text-center">
                    <div class="card-body">
                        <h3 class="text-primary"><%= prestamos != null ? prestamos.size() : 0 %></h3>
                        <p class="card-text">Total Préstamos</p>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Botón nuevo préstamo -->
        <% if ("ADMIN".equals(usuario.getTipo()) || "PROFESOR".equals(usuario.getTipo())) { %>
            <div class="mb-3">
                <a href="prestamos?action=nuevo" class="btn btn-primary">Nuevo Préstamo</a>
            </div>
        <% } %>
        
        <!-- Tabla de préstamos -->
        <div class="card">
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead class="table-light">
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
                                    String textoDias = "";
                                    String badgeClass = "";
                                    
                                    if ("ACTIVO".equals(p.getEstado())) {
                                        long diff = new Date().getTime() - p.getFechadePrestamo().getTime();
                                        long diasTranscurridos = TimeUnit.DAYS.convert(diff, TimeUnit.MILLISECONDS);
                                        long diasRestantes = 15 - diasTranscurridos;
                                        
                                        if (diasRestantes > 5) {
                                            textoDias = diasRestantes + " días";
                                            badgeClass = "bg-success";
                                        } else if (diasRestantes > 0) {
                                            textoDias = diasRestantes + " días";
                                            badgeClass = "bg-warning";
                                        } else {
                                            textoDias = Math.abs(diasRestantes) + " días vencido";
                                            badgeClass = "bg-danger";
                                        }
                                    } else {
                                        textoDias = "Devuelto";
                                        badgeClass = "bg-success";
                                    }
                            %>
                                <tr>
                                    <td><%= p.getId() %></td>
                                    <% if ("ADMIN".equals(usuario.getTipo())) { %>
                                        <td><%= p.getIdUsuario() %></td>
                                    <% } %>
                                    <td><%= p.getIdEjemplar() %></td>
                                    <td><%= sdf.format(p.getFechadePrestamo()) %></td>
                                    <td><%= p.getFechaDeDevolucion() != null ? sdf.format(p.getFechaDeDevolucion()) : "Pendiente" %></td>
                                    <td>
                                        <span class="badge <%= "ACTIVO".equals(p.getEstado()) ? "bg-warning" : "bg-success" %>">
                                            <%= p.getEstado() %>
                                        </span>
                                    </td>
                                    <td>
                                        <% if (p.getMora() > 0) { %>
                                            <strong class="text-danger">$<%= String.format("%.2f", p.getMora()) %></strong>
                                        <% } else { %>
                                            $0.00
                                        <% } %>
                                    </td>
                                    <td><span class="badge <%= badgeClass %>"><%= textoDias %></span></td>
                                    <td>
                                        <% if ("ACTIVO".equals(p.getEstado())) { %>
                                            <a href="prestamos?action=devolver&id=<%= p.getId() %>" class="btn btn-sm btn-success">
                                                Devolver
                                            </a>
                                        <% } %>
                                    </td>
                                </tr>
                            <% }
                            } else { %>
                                <tr>
                                    <td colspan="9" class="text-center">No hay préstamos registrados</td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
        
        <!-- Formulario nuevo préstamo -->
        <% if (mostrarFormulario != null && mostrarFormulario) { %>
        <div class="card mt-4">
            <div class="card-body">
                <h5 class="card-title">Registrar Nuevo Préstamo</h5>
                
                <form method="post" action="prestamos">
                    <input type="hidden" name="action" value="crear">
                    
                    <% if ("ADMIN".equals(usuario.getTipo()) && usuarios != null) { %>
                        <div class="mb-3">
                            <label class="form-label">Usuario</label>
                            <select class="form-select" name="usuarioId" required>
                                <option value="">Seleccione usuario...</option>
                                <% for (Usuario u : usuarios) { %>
                                    <option value="<%= u.getId() %>">
                                        <%= u.getNombre() %> - <%= u.getEmail() %>
                                    </option>
                                <% } %>
                            </select>
                        </div>
                    <% } %>
                    
                    <div class="mb-3">
                        <label class="form-label">Ejemplar</label>
                        <select class="form-select" name="ejemplarId" required>
                            <option value="">Seleccione ejemplar...</option>
                            <% if (ejemplaresDisponibles != null) {
                                for (Ejemplar e : ejemplaresDisponibles) { %>
                                    <option value="<%= e.getId() %>">
                                        <%= e.getTitulo() %> - <%= e.getTipo() %> (Disponibles: <%= e.getCantidadDisponible() %>)
                                    </option>
                            <%  }
                            } %>
                        </select>
                    </div>
                    
                    <div class="alert alert-info">
                        <strong>Información:</strong>
                        <ul class="mb-0">
                            <li>Duración: 15 días</li>
                            <li>Mora diaria: $2.50</li>
                            <li>Límite: 3 préstamos simultáneos</li>
                        </ul>
                    </div>
                    
                    <button type="submit" class="btn btn-primary">Registrar Préstamo</button>
                    <a href="prestamos" class="btn btn-secondary">Cancelar</a>
                </form>
            </div>
        </div>
        <% } %>
        
        <!-- Formulario devolución -->
        <% if (prestamoDevolver != null) { %>
        <div class="card mt-4">
            <div class="card-body">
                <h5 class="card-title">Registrar Devolución</h5>
                
                <div class="alert alert-secondary">
                    <p><strong>ID Préstamo:</strong> <%= prestamoDevolver.getId() %></p>
                    <p><strong>Fecha Préstamo:</strong> <%= sdf.format(prestamoDevolver.getFechadePrestamo()) %></p>
                    <p class="mb-0"><strong>Fecha Actual:</strong> <%= sdf.format(new Date()) %></p>
                </div>
                
                <% if (moraCalculada != null && moraCalculada > 0) { %>
                    <div class="alert alert-warning">
                        <h5>Mora Generada: $<%= String.format("%.2f", moraCalculada) %></h5>
                        <p class="mb-0">Esta mora será agregada al registro del usuario.</p>
                    </div>
                <% } else { %>
                    <div class="alert alert-success">
                        Devolución a tiempo - Sin mora generada
                    </div>
                <% } %>
                
                <form method="post" action="prestamos">
                    <input type="hidden" name="action" value="devolver">
                    <input type="hidden" name="prestamoId" value="<%= prestamoDevolver.getId() %>">
                    
                    <button type="submit" class="btn btn-primary">Confirmar Devolución</button>
                    <a href="prestamos" class="btn btn-secondary">Cancelar</a>
                </form>
            </div>
        </div>
        <% } %>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>