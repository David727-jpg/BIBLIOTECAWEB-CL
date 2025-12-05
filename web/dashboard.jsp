<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="Model.Usuario" %>
<%
    // Validar que haya sesión activa
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login");
        return;
    }
    
    String tipoUsuario = usuario.getTipo();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Biblioteca UDB</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="dashboard">
                <i class="fas fa-book"></i> Biblioteca UDB
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="dashboard">
                            <i class="fas fa-home"></i> Inicio
                        </a>
                    </li>
                    
                    <% if ("ADMIN".equals(tipoUsuario)) { %>
                        <li class="nav-item">
                            <a class="nav-link" href="usuarios">
                                <i class="fas fa-users"></i> Usuarios
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="ejemplares">
                                <i class="fas fa-book-open"></i> Ejemplares
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="prestamos">
                                <i class="fas fa-handshake"></i> Préstamos
                            </a>
                        </li>
                        
                    <% } else { %>
                        <li class="nav-item">
                            <a class="nav-link" href="ejemplares">
                                <i class="fas fa-search"></i> Catálogo
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="prestamos?action=mis-prestamos">
                                <i class="fas fa-list"></i> Mis Préstamos
                            </a>
                        </li>
                    <% } %>
                </ul>
                
                <ul class="navbar-nav">
                    <li class="nav-item">
                        <span class="navbar-text text-white me-3">
                            <i class="fas fa-user-circle"></i> <%= usuario.getNombre() %>
                        </span>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="logout">
                            <i class="fas fa-sign-out-alt"></i> Salir
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
    
    <div class="container mt-4">
        <!-- Bienvenida -->
        <div class="card shadow-sm mb-4">
            <div class="card-body">
                <h2 class="card-title">
                    <i class="fas fa-hand-wave text-warning"></i> Bienvenido, <%= usuario.getNombre() %>!
                </h2>
                <p class="mb-0">
                    Rol: 
                    <% if ("ADMIN".equals(tipoUsuario)) { %>
                        <span class="badge bg-primary">
                            <i class="fas fa-user-shield"></i> ADMINISTRADOR
                        </span>
                    <% } else if ("PROFESOR".equals(tipoUsuario)) { %>
                        <span class="badge bg-success">
                            <i class="fas fa-chalkboard-teacher"></i> PROFESOR
                        </span>
                    <% } else { %>
                        <span class="badge bg-info">
                            <i class="fas fa-user-graduate"></i> ALUMNO
                        </span>
                    <% } %>
                </p>
            </div>
        </div>
        
        <!-- Estadísticas para Admin -->
        <% if ("ADMIN".equals(tipoUsuario)) { 
            Integer totalPrestamosActivos = (Integer) request.getAttribute("totalPrestamosActivos");
            Integer totalEjemplaresDisponibles = (Integer) request.getAttribute("totalEjemplaresDisponibles");
            Integer totalUsuarios = (Integer) request.getAttribute("totalUsuarios");
        %>
            <h3 class="mb-3">
                <i class="fas fa-chart-line text-primary"></i> Estadísticas Generales
            </h3>
            <div class="row g-3 mb-4">
                <div class="col-md-4">
                    <div class="card text-center shadow-sm">
                        <div class="card-body">
                            <i class="fas fa-handshake fa-3x text-warning mb-3"></i>
                            <h3 class="text-warning"><%= totalPrestamosActivos != null ? totalPrestamosActivos : 0 %></h3>
                            <p class="card-text text-muted">Préstamos Activos</p>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <div class="card text-center shadow-sm">
                        <div class="card-body">
                            <i class="fas fa-book-open fa-3x text-success mb-3"></i>
                            <h3 class="text-success"><%= totalEjemplaresDisponibles != null ? totalEjemplaresDisponibles : 0 %></h3>
                            <p class="card-text text-muted">Ejemplares Disponibles</p>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <div class="card text-center shadow-sm">
                        <div class="card-body">
                            <i class="fas fa-users fa-3x text-primary mb-3"></i>
                            <h3 class="text-primary"><%= totalUsuarios != null ? totalUsuarios : 0 %></h3>
                            <p class="card-text text-muted">Usuarios Registrados</p>
                        </div>
                    </div>
                </div>
            </div>
            
            <h3 class="mb-3 mt-5">
                <i class="fas fa-bolt text-warning"></i> Accesos Rápidos
            </h3>
            <div class="row g-3">
                <div class="col-md-4">
                    <a href="usuarios" class="text-decoration-none">
                        <div class="card h-100 shadow-sm hover-card">
                            <div class="card-body text-center">
                                <i class="fas fa-users fa-3x text-primary mb-3"></i>
                                <h4 class="card-title">Gestionar Usuarios</h4>
                                <p class="text-muted">Crear y administrar usuarios del sistema</p>
                            </div>
                        </div>
                    </a>
                </div>
                
                <div class="col-md-4">
                    <a href="ejemplares" class="text-decoration-none">
                        <div class="card h-100 shadow-sm hover-card">
                            <div class="card-body text-center">
                                <i class="fas fa-book-open fa-3x text-success mb-3"></i>
                                <h4 class="card-title">Gestionar Ejemplares</h4>
                                <p class="text-muted">Agregar libros, revistas, CDs y tesis</p>
                            </div>
                        </div>
                    </a>
                </div>
                
                <div class="col-md-4">
                    <a href="prestamos" class="text-decoration-none">
                        <div class="card h-100 shadow-sm hover-card">
                            <div class="card-body text-center">
                                <i class="fas fa-handshake fa-3x text-warning mb-3"></i>
                                <h4 class="card-title">Gestionar Préstamos</h4>
                                <p class="text-muted">Registrar préstamos y devoluciones</p>
                            </div>
                        </div>
                    </a>
                </div>
            </div>
            
        <% } else { 
            // Estadísticas para Profesor/Alumno
            Long misPrestamosActivos = (Long) request.getAttribute("misPrestamosActivos");
            Integer totalEjemplaresDisponibles = (Integer) request.getAttribute("totalEjemplaresDisponibles");
            Double moraPendiente = usuario.getMora();
        %>
            <h3 class="mb-3">
                <i class="fas fa-user-circle text-info"></i> Mi Información
            </h3>
            <div class="row g-3 mb-4">
                <div class="col-md-4">
                    <div class="card text-center shadow-sm">
                        <div class="card-body">
                            <i class="fas fa-book fa-3x text-warning mb-3"></i>
                            <h3 class="text-warning"><%= misPrestamosActivos != null ? misPrestamosActivos : 0 %></h3>
                            <p class="card-text text-muted">Mis Préstamos Activos</p>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <div class="card text-center shadow-sm">
                        <div class="card-body">
                            <i class="fas fa-check-circle fa-3x text-success mb-3"></i>
                            <h3 class="text-success"><%= totalEjemplaresDisponibles != null ? totalEjemplaresDisponibles : 0 %></h3>
                            <p class="card-text text-muted">Ejemplares Disponibles</p>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <div class="card text-center shadow-sm">
                        <div class="card-body">
                            <i class="fas fa-dollar-sign fa-3x <%= moraPendiente > 0 ? "text-danger" : "text-success" %> mb-3"></i>
                            <h3 class="<%= moraPendiente > 0 ? "text-danger" : "text-success" %>">
                                $<%= String.format("%.2f", moraPendiente) %>
                            </h3>
                            <p class="card-text text-muted">Mora Pendiente</p>
                        </div>
                    </div>
                </div>
            </div>
            
            <% if (moraPendiente > 0) { %>
                <div class="alert alert-warning shadow-sm" role="alert">
                    <i class="fas fa-exclamation-triangle"></i>
                    <strong>Atención:</strong> Tienes mora pendiente. 
                    Debes pagarla antes de realizar nuevos préstamos.
                </div>
            <% } %>
            
            <h3 class="mb-3 mt-4">
                <i class="fas fa-tasks text-primary"></i> Opciones
            </h3>
            <div class="row g-3">
                <div class="col-md-4">
                    <a href="ejemplares?action=disponibles" class="text-decoration-none">
                        <div class="card h-100 shadow-sm hover-card">
                            <div class="card-body text-center">
                                <i class="fas fa-search fa-3x text-primary mb-3"></i>
                                <h4 class="card-title">Buscar Ejemplares</h4>
                                <p class="text-muted">Ver catálogo de libros disponibles</p>
                            </div>
                        </div>
                    </a>
                </div>
                
                <div class="col-md-4">
                    <a href="prestamos?action=mis-prestamos" class="text-decoration-none">
                        <div class="card h-100 shadow-sm hover-card">
                            <div class="card-body text-center">
                                <i class="fas fa-list fa-3x text-success mb-3"></i>
                                <h4 class="card-title">Mis Préstamos</h4>
                                <p class="text-muted">Ver historial de préstamos</p>
                            </div>
                        </div>
                    </a>
                </div>
                
                <% if ("PROFESOR".equals(tipoUsuario)) { %>
                <div class="col-md-4">
                    <a href="prestamos?action=nuevo" class="text-decoration-none">
                        <div class="card h-100 shadow-sm hover-card">
                            <div class="card-body text-center">
                                <i class="fas fa-plus-circle fa-3x text-warning mb-3"></i>
                                <h4 class="card-title">Solicitar Préstamo</h4>
                                <p class="text-muted">Realizar nuevo préstamo</p>
                            </div>
                        </div>
                    </a>
                </div>
                <% } %>
            </div>
        <% } %>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <style>
        .hover-card {
            transition: all 0.3s ease;
        }
        .hover-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.25) !important;
        }
    </style>
</body>
</html>