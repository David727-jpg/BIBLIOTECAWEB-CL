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
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <!-- Menu superior -->
    <nav class="navbar">
        <h1>Sistema de Biblioteca UDB</h1>
        <div class="navbar-menu">
            <a href="dashboard">Inicio</a>
            
            <% if ("ADMIN".equals(tipoUsuario)) { %>
                <a href="usuarios">Usuarios</a>
                <a href="ejemplares">Ejemplares</a>
                <a href="prestamos">Préstamos</a>
                <a href="configuracion">Configuración</a>
            <% } else { %>
                <a href="ejemplares">Catálogo</a>
                <a href="prestamos?action=mis-prestamos">Mis Préstamos</a>
            <% } %>
            
            <a href="logout">Salir</a>
        </div>
    </nav>
    
    <div class="container">
        <!-- Bienvenida -->
        <div class="card">
            <h2>Bienvenido, <%= usuario.getNombre() %>!</h2>
            <p>
                Rol: <span class="badge badge-<%= tipoUsuario.toLowerCase() %>">
                    <%= tipoUsuario %>
                </span>
            </p>
        </div>
        
        <!-- Estadísticas para Admin -->
        <% if ("ADMIN".equals(tipoUsuario)) { 
            Integer totalPrestamosActivos = (Integer) request.getAttribute("totalPrestamosActivos");
            Integer totalEjemplaresDisponibles = (Integer) request.getAttribute("totalEjemplaresDisponibles");
            Integer totalUsuarios = (Integer) request.getAttribute("totalUsuarios");
        %>
            <h3 style="margin-bottom: 1rem;">Estadísticas Generales</h3>
            <div class="grid">
                <div class="stat-card">
                    <h3><%= totalPrestamosActivos != null ? totalPrestamosActivos : 0 %></h3>
                    <p>Préstamos Activos</p>
                </div>
                
                <div class="stat-card">
                    <h3><%= totalEjemplaresDisponibles != null ? totalEjemplaresDisponibles : 0 %></h3>
                    <p>Ejemplares Disponibles</p>
                </div>
                
                <div class="stat-card">
                    <h3><%= totalUsuarios != null ? totalUsuarios : 0 %></h3>
                    <p>Usuarios Registrados</p>
                </div>
            </div>
            
            <div style="margin-top: 2rem;">
                <h3 style="margin-bottom: 1rem;">Accesos Rápidos</h3>
                <div class="grid">
                    <a href="usuarios" class="card" style="text-decoration: none; color: inherit;">
                        <h4>Gestionar Usuarios</h4>
                        <p style="color: #666;">Crear y administrar usuarios del sistema</p>
                    </a>
                    
                    <a href="ejemplares" class="card" style="text-decoration: none; color: inherit;">
                        <h4>Gestionar Ejemplares</h4>
                        <p style="color: #666;">Agregar libros, revistas, CDs y tesis</p>
                    </a>
                    
                    <a href="prestamos" class="card" style="text-decoration: none; color: inherit;">
                        <h4>Gestionar Préstamos</h4>
                        <p style="color: #666;">Registrar préstamos y devoluciones</p>
                    </a>
                </div>
            </div>
            
        <% } else { 
            // Estadísticas para Profesor/Alumno
            Long misPrestamosActivos = (Long) request.getAttribute("misPrestamosActivos");
            Integer totalEjemplaresDisponibles = (Integer) request.getAttribute("totalEjemplaresDisponibles");
            Double moraPendiente = usuario.getMora();
        %>
            <h3 style="margin-bottom: 1rem;">Mi Información</h3>
            <div class="grid">
                <div class="stat-card">
                    <h3><%= misPrestamosActivos != null ? misPrestamosActivos : 0 %></h3>
                    <p>Mis Préstamos Activos</p>
                </div>
                
                <div class="stat-card">
                    <h3><%= totalEjemplaresDisponibles != null ? totalEjemplaresDisponibles : 0 %></h3>
                    <p>Ejemplares Disponibles</p>
                </div>
                
                <div class="stat-card">
                    <h3>$<%= String.format("%.2f", moraPendiente) %></h3>
                    <p>Mora Pendiente</p>
                </div>
            </div>
            
            <% if (moraPendiente > 0) { %>
                <div class="alert alert-warning" style="margin-top: 1rem;">
                    <strong>Atención:</strong> Tienes mora pendiente. 
                    Debes pagarla antes de realizar nuevos préstamos.
                </div>
            <% } %>
            
            <div style="margin-top: 2rem;">
                <h3 style="margin-bottom: 1rem;">Opciones</h3>
                <div class="grid">
                    <a href="ejemplares?action=disponibles" class="card" style="text-decoration: none; color: inherit;">
                        <h4>Buscar Ejemplares</h4>
                        <p style="color: #666;">Ver catálogo de libros disponibles</p>
                    </a>
                    
                    <a href="prestamos?action=mis-prestamos" class="card" style="text-decoration: none; color: inherit;">
                        <h4>Mis Préstamos</h4>
                        <p style="color: #666;">Ver historial de préstamos</p>
                    </a>
                    
                    <% if ("PROFESOR".equals(tipoUsuario)) { %>
                    <a href="prestamos?action=nuevo" class="card" style="text-decoration: none; color: inherit;">
                        <h4>Solicitar Préstamo</h4>
                        <p style="color: #666;">Realizar nuevo préstamo</p>
                    </a>
                    <% } %>
                </div>
            </div>
        <% } %>
    </div>
</body>
</html>